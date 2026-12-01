import AppKit
import Carbon.HIToolbox
import Combine
import Network
import StoxCore

@main
@MainActor
final class AppDelegate: NSObject, NSApplicationDelegate {
    static func main() {
        // Xcode 单元测试宿主不初始化真实设置、行情、热键或同步。
        if ProcessInfo.processInfo.environment["XCTestConfigurationFilePath"] != nil {
            NSApplication.shared.run()
            return
        }
        #if STOX_UI_FIXTURE
        UIFixture.prepare()
        #endif
        // 设置里点了“立即重新启动”打开的新实例：先等旧的退出。
        LanguageSetting.waitForPreviousInstance(arguments: ProcessInfo.processInfo.arguments)
        _ = LanguageSetting.atLaunch
        let app = NSApplication.shared
        let delegate = AppDelegate()
        app.delegate = delegate
        // 只有菜单栏图标，不在 Dock 里显示。Info.plist 里也设了 LSUIElement，这里再设一次，`swift run` 直接运行时同样生效。
        app.setActivationPolicy(.accessory)
        app.run()
    }

    #if STOX_UI_FIXTURE
    private let settings = SettingsStore(defaults: UIFixture.defaults)
    private lazy var store = QuoteStore(settings: settings, provider: UIFixture.provider, backup: nil,
                                        cryptoProvider: UIFixture.provider,
                                        defaults: UIFixture.defaults, clock: UIFixture.clock)
    private lazy var sync = SyncManager(store: store, settings: settings, defaults: UIFixture.defaults,
                                       location: .override(UIFixture.root.appendingPathComponent("sync")), watchesChanges: false)
    private var fixtureControls: UIFixtureControls?
    #else
    private let settings = SettingsStore()
    private lazy var store = QuoteStore(settings: settings)
    private lazy var sync = SyncManager(store: store, settings: settings)
    #endif
    #if !APP_STORE
    private let updater = Updater.shared
    #endif
    private var linkHandler: StoxLinkHandler?
    private let linkInbox = StoxIntentSupport.links
    private var statusController: StatusItemController?
    private var hotKey: HotKey?
    private var cancellables = Set<AnyCancellable>()
    private var signalSources: [DispatchSourceSignal] = []
    private let pathMonitor = NWPathMonitor()
    private var networkWasAvailable: Bool?
    private let widgetPublisher = WidgetPublisher()

    func applicationDidFinishLaunching(_ notification: Notification) {
        installSignalHandlers()
        MainMenu.install()
        let controller = StatusItemController(store: store, settings: settings, sync: sync)
        statusController = controller
        SettingsWindowController.shared.configure(settings: settings, store: store, sync: sync)

        #if !STOX_UI_FIXTURE
        store.$items.combineLatest(store.$quotes)
            .receive(on: RunLoop.main)
            .sink { [weak self] items, quotes in self?.widgetPublisher.publish(items: items, quotes: quotes) }
            .store(in: &cancellables)

        Notifier.shared.setUp()
        Notifier.shared.onOpen = { [weak self] route in
            if route == Notifier.aboutRoute {
                SettingsWindowController.shared.show(page: .about)
            } else if let route, route.hasPrefix(Notifier.symbolRoutePrefix),
                      let symbol = Symbol(String(route.dropFirst(Notifier.symbolRoutePrefix.count))) {
                self?.statusController?.reveal(symbol)
            } else {
                self?.statusController?.openPanel()
            }
        }
        store.onAlert = { [weak self] trigger in
            guard let self, self.settings.alertsEnabled else { return }
            Notifier.shared.post(trigger)
        }
        store.onCloseSummary = { note in
            Notifier.shared.postSummary(note)
        }
        #endif
        #if !APP_STORE && !STOX_UI_FIXTURE
        updater.notify = { candidate in
            Notifier.shared.postUpdate(title: L("Stox 有新版本 %@", candidate.release.version?.description ?? candidate.release.tagName),
                                      body: L("打开行情面板点“更新”，自动下载安装并重新启动"))
        }
        // Frit 默认重启入口先创建交接 helper 再退出 App。
        // onRelaunch 在交接前调用，不能在该通知里提前 terminate。
        #endif

        store.start()
        #if !STOX_UI_FIXTURE
        pathMonitor.pathUpdateHandler = { [weak self] path in
            let available = path.status == .satisfied
            Task { @MainActor [weak self] in
                guard let self else { return }
                if self.networkWasAvailable == false, available { self.store.networkDidRecover() }
                self.networkWasAvailable = available
            }
        }
        pathMonitor.start(queue: DispatchQueue(label: "stox.network-path"))
        sync.start()
        #if !APP_STORE
        updater.startAutomaticChecks { [weak self] in
            self?.settings.autoCheckUpdates ?? false
        }
        #endif

        settings.$hotKeyEnabled.combineLatest(settings.$toggleHotkey)
            .removeDuplicates { $0 == $1 }
            .sink { [weak self] enabled, binding in self?.setHotKey(enabled: enabled, binding: binding) }
            .store(in: &cancellables)
        #else
        fixtureControls = UIFixtureControls(settings: settings, store: store, sync: sync, controller: controller)
        fixtureControls?.show()
        #endif

        let workspace = NSWorkspace.shared.notificationCenter
        workspace.addObserver(self, selector: #selector(systemWillSleep), name: NSWorkspace.willSleepNotification, object: nil)
        workspace.addObserver(self, selector: #selector(systemDidWake), name: NSWorkspace.didWakeNotification, object: nil)

        settings.recordLaunch(version: AppInfo.version)
        Log.info("Stox 已启动，版本 \(AppInfo.version)（\(Bundle.main.bundleURL.path)）")
        handleLaunchArguments()
        linkHandler = StoxLinkHandler(show: { [weak self] in self?.statusController?.openPanel() },
                                      add: { [weak self] symbol in
            self?.store.add(symbol)
            self?.statusController?.reveal(symbol)
        }, reveal: { [weak self] symbol in
            self?.statusController?.reveal(symbol)
        }, fetch: { [weak self] symbol in
            guard let self else { return nil }
            return try await self.store.previewQuotes(for: [symbol])[symbol]
        })
        linkInbox.start { [weak self] in self?.linkHandler?.handle($0) }
    }

    func application(_ application: NSApplication, open urls: [URL]) {
        linkInbox.receive(urls)
    }

    /// 再次打开程序（在访达里双击）时打开设置。
    func applicationShouldHandleReopen(_ sender: NSApplication, hasVisibleWindows flag: Bool) -> Bool {
        SettingsWindowController.shared.show(page: nil)
        return false
    }

    func applicationWillTerminate(_ notification: Notification) {
        linkInbox.stop()
        linkHandler?.cancel()
        pathMonitor.cancel()
        store.stop()
        sync.flushBeforeQuit()
        Log.info("Stox 已退出")
        Log.flush()
    }

    /// kill、终端里 Ctrl+C 这类信号也走正常退出，没写上去的 iCloud 改动会先写完。
    private func installSignalHandlers() {
        for signalNumber in [SIGTERM, SIGINT, SIGHUP] {
            signal(signalNumber, SIG_IGN)
            let source = DispatchSource.makeSignalSource(signal: signalNumber, queue: .main)
            source.setEventHandler {
                NSApp.terminate(nil)
            }
            source.resume()
            signalSources.append(source)
        }
    }

    /// 全局快捷键（默认 ⌃⌥S）：在任何 App 里一键打开或关闭面板。被其他程序占用时在设置里提示。
    private func setHotKey(enabled: Bool, binding: HotkeyBinding) {
        hotKey = nil
        guard enabled else {
            settings.hotkeyUnavailable = false
            return
        }
        hotKey = HotKey(keyCode: binding.keyCode, modifiers: binding.modifiers) { [weak self] in
            self?.statusController?.togglePanel()
        }
        settings.hotkeyUnavailable = hotKey == nil
        if hotKey == nil {
            Log.error("快捷键 \(binding.display) 注册失败，可能已被其他程序占用")
        }
    }

    // 睡眠时停止轮询，唤醒后立即刷新一次，顺便看看 iCloud 里有没有别的 Mac 的改动。
    @objc private func systemWillSleep(_ notification: Notification) {
        store.stop()
    }

    @objc private func systemDidWake(_ notification: Notification) {
        store.restart()
        sync.panelWillOpen()
    }

    /// 调试和 CI 用的启动参数：
    ///   Stox --show-panel [--expand sh600519] [--search 腾讯]   打开面板并打印诊断信息
    ///        [--chart intraday|fiveDay|day|week|month|orderBook] [--keys down,down,enter]   走势图的周期、依次模拟的按键
    ///        [--edit sh600519]                                  直接打开这只的持仓、提醒与简称页
    ///        [--group 科技]                                      直接打开这个分组的编辑页
    ///        [--alerts]                                         直接打开最近的提醒
    ///        [--rank]                                           直接打开 A 股涨跌榜
    ///        [--pin-panel]                                      显式保持本次面板打开，供测量使用
    ///        [--export-backup 路径] [--import-backup 路径]       启动时导出备份，或者用备份替换自选（不问）
    ///   Stox --show-settings [general|display|sync|about]      打开设置窗口并打印窗口位置
    ///   Stox --check-update                                    先检查一次更新再打开上面两者（只有 GitHub 版）
    ///   Stox --install-update                                  检查并直接安装新版本（只有 GitHub 版）
    private func handleLaunchArguments() {
        let arguments = ProcessInfo.processInfo.arguments
        func value(after flag: String) -> String? {
            guard let index = arguments.firstIndex(of: flag), index + 1 < arguments.count else { return nil }
            let next = arguments[index + 1]
            return next.hasPrefix("--") ? nil : next
        }
        let showPanel = arguments.contains("--show-panel")
        let showSettings = arguments.contains("--show-settings")
        #if APP_STORE
        let checkUpdate = false
        let installUpdate = false
        #else
        let checkUpdate = arguments.contains("--check-update")
        let installUpdate = arguments.contains("--install-update")
        #endif
        guard showPanel || showSettings || checkUpdate || installUpdate else { return }
        // CI 用：是哪个版本、是不是在沙盒里运行（沙盒里系统会设 APP_SANDBOX_CONTAINER_ID）。
        let sandboxed = ProcessInfo.processInfo.environment["APP_SANDBOX_CONTAINER_ID"] != nil
        print("STOX_DIAG flavor=\(AppInfo.flavor) sandboxed=\(sandboxed) sync_container=\(CloudFile.hasContainerEntitlement)")
        fflush(stdout)
        let page = value(after: "--show-settings").flatMap(SettingsPage.init(rawValue:))
        let expand = value(after: "--expand").flatMap { Symbol($0) }
        let search = value(after: "--search")
        let chart = value(after: "--chart").flatMap(ChartPeriod.init(rawValue:))
        let edit = value(after: "--edit").flatMap { Symbol($0) }
        let group = value(after: "--group")
        let alerts = arguments.contains("--alerts")
        let rank = arguments.contains("--rank")
        let calendar = arguments.contains("--calendar")
        if let path = value(after: "--export-backup") {
            do {
                try sync.backupData().write(to: URL(fileURLWithPath: path), options: .atomic)
                print("STOX_DIAG backup_exported=\(store.items.count)")
            } catch {
                print("STOX_DIAG backup_error=\(error.localizedDescription)")
            }
        }
        if let path = value(after: "--import-backup") {
            if let data = try? Data(contentsOf: URL(fileURLWithPath: path)), let document = try? SyncDocument.decode(data) {
                sync.importBackup(document.content, replace: true)
                print("STOX_DIAG backup_imported=\(document.content.watchlist.count)")
            } else {
                print("STOX_DIAG backup_error=unreadable")
            }
        }
        let keys = (value(after: "--keys") ?? "").split(separator: ",").compactMap { PanelKey(rawValue: String($0)) }
        if let chart {
            settings.chartPeriod = chart
        }

        Task { @MainActor [weak self] in
            try? await Task.sleep(nanoseconds: 4_000_000_000)
            guard let self else { return }
            #if !APP_STORE
            if installUpdate {
                await self.updater.checkAndInstall()
                if case .failed(_, let failure) = self.updater.phase {
                    let code: String
                    switch failure {
                    case .noArchive: code = "noArchive"
                    case .checksumMismatch: code = "checksumMismatch"
                    default: code = "other"
                    }
                    print("STOX_UPDATE_RESULT failure=\(code)")
                    fflush(stdout)
                }
                return
            }
            if checkUpdate {
                await self.updater.check(manual: true)
            }
            #endif
            if showSettings {
                SettingsWindowController.shared.show(page: page ?? .general)
                try? await Task.sleep(nanoseconds: 2_000_000_000)
                SettingsWindowController.shared.printDiagnostics()
            } else if showPanel {
                self.statusController?.openPanel(
                    route: edit.map { PanelRoute.edit($0) } ?? group.map { PanelRoute.group($0, member: nil) }
                        ?? (alerts ? .alerts : (rank ? .rank : (calendar ? .calendar : .list))),
                    expand: expand, search: search, keys: keys, printDiagnostics: true
                )
                if arguments.contains("--pin-panel") {
                    self.settings.panelPinned = true
                }
            }
        }
    }
}
