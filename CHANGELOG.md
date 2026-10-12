# 更新日志

每个版本发布时，对应的这一节会放在 GitHub 发布说明的最前面，App 里“关于与更新”页显示的也是这一节。

## 1.10.0（未发布）

### 中文

- 行情小组件：macOS 14 起可在桌面或通知中心查看单只证券和自选列表，显示行情时间与缓存状态，点击回到 Stox。

### English

- Quote widgets: view a stock or your watchlist on the desktop or in Notification Center on macOS 14 and later, with quote timestamps and cached-data indicators. Click to open Stox.

## 1.9.0（2026-11-08）

### 中文

- 数字货币价格提醒编辑保留八位小数，避免重新打开并保存时改变阈值。

- 新增数字货币行情：搜索 BTC/USDT、ETH/USDT、SOL/USDT 等常用现货交易对，加入自选与菜单栏；明确标注 Binance 来源、USDT 单位和滚动 24 小时涨跌。
- 提供最近 24 小时走势及日、周、月 K 线，按需加载；数字货币全天候刷新，周末也保持更新。
- 数字货币与股票行情独立请求、独立恢复；接口暂不可用时保留原报价和时间并提示未更新，支持受限并发、取消和失败退避。

### English

- Preserve eight decimal places when editing crypto price alerts so reopening and saving does not change thresholds.

- Add common crypto spot pairs such as BTC/USDT, ETH/USDT and SOL/USDT to search, the watchlist and menu bar, with Binance attribution, USDT units and rolling 24-hour changes.
- View the past 24 hours and daily, weekly or monthly candles, loaded on demand. Crypto refreshes around the clock, including weekends.
- Fetch and recover crypto independently from stocks. Unavailable data keeps its original price and timestamp with a warning; requests have bounded concurrency, cancellation and failure backoff.

## 1.8.1（2026-11-07）

### 中文

- 榜单切换：忽略旧请求较晚返回的结果与错误，加载新榜单时清除上次的错误提示；离开页面后不再接纳已取消请求的结果。
- 修正行情数据的异常数字处理，避免无效价格、成交量或单位换算溢出影响行情与持仓显示。
- 行业榜：没有领涨股时仍清晰显示行业行情，并向屏幕阅读器提供名次、行业与涨跌幅。
- 盘前盘后行情：分批获取美股价格，快速关闭面板、切换自选或移除证券时，不再让旧请求回填数据。

### English

- Keep ranking results and errors tied to the current request when switching lists, clear stale errors when loading a new list, and discard results from canceled requests after leaving the page.
- Reject invalid quote prices and omit non-finite optional fields or overflowing unit conversions before they reach quote and portfolio views.
- Keep industry rankings readable when no leading stock is available, with rank, industry and change announced to screen readers.
- Fetch extended-hours quotes in small batches and discard stale results after closing the panel, changing the watchlist or removing a symbol.

## 1.8.0（2026-11-03）

### 中文

- 提供 DMG 拖拽安装包，打开后把 Stox 拖到「应用程序」即可安装；应用内更新继续自动完成。

### English

- Install from a DMG by dragging Stox to Applications. In-app updates continue to install automatically.

## 1.7.2（2026-10-19）

### 中文

- 修正面板自动关闭：鼠标移出后无需点击即可关闭，快速移回、操作菜单及拖动时不误关；“本次保持打开”仍可临时置顶。

### English

- Close the panel when the mouse pointer leaves, without requiring a click. Quick re-entry, menus and dragging avoid premature closing; Keep Open for This Session still pins the current opening.

## 1.7.1（2026-10-18）

### 中文

- 复制诊断信息时仅读取有限的最近日志，避免超大旧文件占用过多内存；保留当前及上一份日志的顺序，不改写文件。

### English

- Bound recent log reads when copying diagnostics, preserving current/previous log order without rewriting oversized old files.

## 1.7.0（未发布）

### 中文

- 精简行情面板顶部标题卡片，市场状态、更新时间和刷新整合到底栏；置顶移至菜单且仅本次打开有效，每次重新打开默认失焦关闭。

### English

- Simplify the quotes panel with market status, update time and refresh in the bottom bar. Keep-open is a menu option for the current opening; reopening restores automatic closing on focus loss.

## 1.6.2（未发布）

### 中文

- 解决 iCloud 冲突时，在同一次文件协调中重读并合并最新内容；保留其他编辑器尚未保存的修改，写回成功后才清理已处理的冲突版本。

### English

- Re-read and merge the latest contents within one coordinated write when resolving iCloud conflicts. Preserve unsaved edits from other file presenters and clear captured conflicts only after the write succeeds.

## 1.6.1（未发布）

### 中文

- 更新检查、下载安装和更新界面统一采用 Frit；保留已有跳过版本和通知偏好，支持原地更新及从临时位置搬入应用程序，继续校验附件和开发者签名。

### English

- Use Frit for update checks, installation and update views while preserving skipped versions and notification preferences. In-place updates, relocation from temporary locations and archive/developer verification remain available.

## 1.6.0（未发布）

### 中文

- 快捷指令新增查询证券价格和打开行情面板。价格以数值返回，可接到后续操作；查询不会添加自选或改动剪贴板。

### English

- Add Shortcuts actions to get a stock price as a number and open the quotes panel. Price queries leave the watchlist and clipboard unchanged.

## 1.5.0（未发布）

### 中文

- 支持stox://链接打开面板、添加证券和复制报价。新命令、退出或等待期间检测到剪贴板变化时，不提交旧报价。

### English

- Add stox:// links to open the panel, add a symbol and copy a quote. New commands, shutdown or detected clipboard changes discard pending quote results.

## 1.4.4（未发布）

### 中文

- 统一更新版本的比较规则：正确比较数字测试版后缀，忽略构建信息；版本号无法解析时不提示更新。

### English

- Use shared update version comparison: compare numeric prerelease identifiers correctly, ignore build metadata, and reject unparseable versions when checking for updates.

## 1.4.3（未发布）

### 中文

- 关闭、切换图表或删除自选后丢弃旧请求的迟到结果；替换自选时清理已删除证券的图表缓存，保留当前自选的缓存和刷新节奏。

### English

- Discard delayed chart results after closing, switching charts or removing a symbol. Replacing the watchlist clears removed symbols’ chart caches while preserving current members and refresh intervals.

## 1.4.2（未发布）

### 中文

- 关闭或重新开启 iCloud 同步后，丢弃旧会话的迟到结果和错误，避免旧持仓、设置或同步状态覆盖当前内容；首次开启的取消和开机容器查找也按会话处理。启动后立即打开面板时继续安装文件监听。已开始的协调文件写入可能仍会完成。

### English

- Discard delayed results and errors from previous iCloud sync sessions after stopping or restarting sync. Canceled initial setup and startup container discovery also keep their session boundaries. Opening the panel immediately after startup keeps file watching active. Coordinated file writes that have already started may still complete.

## 1.4.1（未发布）

### 中文

- 复制持仓和买卖表格时保留股数、成本、价格、费用、盈亏和每股送转的原始数值精度；微小持仓及显式零送转可重新导入，重复导入不会因舍入或零值缺失增加交易。

### English

- Preserve the original numeric precision of shares, costs, prices, fees, realized profit and bonus shares in copied holdings and trade tables. Tiny positions and explicit zero bonuses can be re-imported without duplicate trades caused by rounding or omitted zero values.

## 1.4.0（2026-10-11）

### 中文

- 新增繁體中文介面與語言選項，支援港台系統語言；行情、自選、搜尋和榜單名稱按繁體顯示，保留儲存及同步中的原始名稱與證券代號。

### English

- Add a Traditional Chinese interface and language option, including Taiwan and Hong Kong language preferences. Security names display in Traditional Chinese while stored and synced source names and symbols stay unchanged.

## 1.3.0（2026-10-11）

### 中文

- 可粘贴导入持仓和买卖表格，预览逐行错误后选择合并或替换；支持费用、分红送转和去重，确认后保存并同步。导出代码保留市场前缀，避免重新导入时混淆证券。

### English

- Paste holdings and trade tables, preview row errors, and choose merge or replace. Fees, bonus dividends and deduplication are supported; confirmed imports save and sync. Exported symbols retain market prefixes for reliable re-import.

## 1.2.0（2026-10-11）

### 中文

- 打开盈亏日历时，用日 K 补齐最近最多 60 个交易日的缺失盈亏；估算格用浅色标明并计入合计，保留已有记录，跳过买卖、分红当天和数据不齐的市场。

### English

- Opening the P&L calendar fills missing daily P&L from up to 60 recent trading days of candlesticks. Lighter cells mark estimates included in totals; existing records, trade and dividend days, and markets with incomplete data are preserved or skipped.

## 1.1.0（2026-10-11）

### 中文

- 买卖和分红可记录手续费与税费：买入费用计入成本，卖出和分红按净额记录盈亏，当天费用计入今日盈亏；导出表格包含费用。

### English

- Record fees and taxes for buys, sells, and dividends. Buy fees add to cost, sell and dividend profit is net of fees, today's fees count toward daily P&L, and exports include fees.

## 1.0.5（2026-10-11）

### 中文

- 价格提醒会检查当日最高、最低价，补上睡眠或离线期间已触及的目标；通知显示触及的价格，每个条件每天仍只提醒一次。

### English

- Price alerts now check the day's high and low to catch targets reached while your Mac was asleep or offline. Notifications show the touched price, with each condition still firing only once per day.

## 1.0.4（2026-10-08）

### 中文

- 半日市行情长时间停更后按休市处理，减少无效刷新并提前记录收盘盈亏；保留正常午休，行情恢复后自动恢复交易状态。

### English

- Detect early market closures when quotes stop updating, reduce unnecessary refreshes, and record closing profit sooner. Normal lunch breaks are preserved, and fresh quotes restore trading status.

## 1.0.3（2026-10-08）

### 中文

- 修复需要管理员授权的更新：保留已暂存的新版本，清理残留时优先使用本次下载的包，失败时保留旧版本供回滚。

### English

- Fix updates requiring administrator approval: keep the staged download, prefer the current download over leftovers, and preserve the previous version for rollback.

## 1.0.2（2026-10-08）

### 中文

- 关于页补充新浪财经作为环球股指与备用行情的数据来源。

### English

- About now credits Sina Finance for global indices and backup quotes.

## 1.0.1（2026-10-08）

### 中文

- 关于页可一键复制脱敏诊断信息，反馈表单自动填写版本和系统；日志轮转保留上一份，方便排查问题。

### English

- Copy redacted diagnostics from About, with version and system prefilled in bug reports. Log rotation retains the previous file for troubleshooting.

## 1.0.0（2026-10-08）

### 中文

- 菜单栏悬停行情：显示所有固定股票的完整名称、代码、现价和涨跌幅；右键手动隐藏行情时仍不显示，保护隐私。

### English

- Menu bar hover quotes: see every pinned stock's full name, symbol, price and percentage change. Manually hiding quotes still keeps them private.

## 0.50.5（2026-10-07）

### 中文

- 行情主备数据源都连接失败时逐步放慢重试，面板显示倒计时；网络恢复后立即重新取行情。

### English

- When both quote sources fail, retries slow down and the panel shows a countdown. Quotes refresh immediately when the network returns.

## 0.50.4（2026-10-07）

### 中文

- 盘前盘后价只在面板打开时刷新，打开时立即获取，关闭后停止，减少后台无用请求。

### English

- Extended-hours prices refresh only while the panel is open, fetch immediately on opening, and stop when it closes to reduce background requests.

## 0.50.3（2026-10-06）

### 中文

- 更新说明：英文界面按英文显示新版本改动，旧版本没有英文时仍显示中文；GitHub 发布页的安装说明也提供两种语言。

### English

- Release notes: new changes appear in English when using the English interface, with Chinese as the fallback for older versions. GitHub installation instructions are also bilingual.

## 0.50.2（2026-10-06）

- 同步文件读到新版本的证券或交易类型时，原始内容会保留并按原位置写回，编辑已知证券、重新启动或合并同步都不会把它们静默丢掉。

## 0.50.1

- iCloud 同步：两台 Mac 同时修改不同证券或不同设置时保留双方的改动；同一项发生冲突时再按改动时间取舍，减少持仓和备注被覆盖。


## 0.50.0

- 通知被关掉时会提示：系统设置里关掉了 Stox 的通知，价格提醒其实发不出来，现在设置的“价格提醒”、编辑提醒的地方和面板底部都会说一声，点一下就能打开系统设置。

## 0.49.0

- 英文界面里指数、美股、港股和期货外汇显示英文名称，菜单栏上是简称或代码，常见指数也能按英文名搜到。A 股、场外基金和中文界面照旧。
- 英文界面第一次打开时，默认自选换成美股三大指数、几家美股大公司、伦敦金和欧元美元，“添加常用指数”加的也是美股指数；已经有自选的不受影响。
- 自选里可以加日经225、富时100、德国DAX 等十个环球股指，只有报价，没有走势图，也不能填持仓；列表上方的“期货外汇”改叫“环球”。用 iCloud 同步的几台 Mac 请都更新到这个版本，旧版本会把环球股指从同步的自选里去掉。

## 0.48.0

- 设置的“通用”页可以选界面语言：跟随系统（默认）、English 或简体中文，重新启动后生效，只影响这台 Mac。从 0.47.0 起界面默认跟随系统语言，系统语言不是中文时显示英文。

## 0.47.0

- 分时图和 K 线上画出提醒价：价格提醒和止盈止损的价位画成虚线，涨跌幅提醒折成价格画在分时图上；不想看可以在设置的“显示”页关掉“画提醒线”。

## 0.46.0

- 签名并通过了苹果公证：下载解压后双击就能打开，不用再在终端里解除隔离，也不用去“隐私与安全性”里点“仍要打开”。

## 0.45.0

- 菜单栏的行情可以排成上下两行：价格在上、涨跌幅在下，同样的地方能放下更多只，盈亏也是金额在上、比例在下。在设置的“显示”页的“排列方式”里选。

## 0.44.0

- A 股显示涨跌停价：个股和 ETF 展开后多一行涨停价、跌停价、市净率和量比（ETF 没有市净率）。

## 0.43.0

- 盈亏日历可以按年看：每个月一格，写着那个月的盈亏合计，下面是全年合计；点一格回到按月看那个月。

## 0.42.0

- 国际期货有分时图了：展开后和列表里都能看到，横轴从开盘画满 24 小时，标着北京时间。外汇还是没有走势图。

## 0.41.0

- 自选里可以加期货外汇：黄金、原油等国际期货和美元人民币等外汇，搜“黄金”“gold”就有，能固定到菜单栏、设价格提醒，列表上方可以只看“期货外汇”。展开后只有报价，没有走势图，也不能填持仓。

## 0.40.0

- 菜单栏的盈亏可以选显示今日盈亏还是持仓盈亏，在设置的“显示”页里选。
- 盈亏日历里今天那一格描一圈边。

## 0.39.0

- 隔了几个版本才更新时，面板上方的“已更新到 x.y.z”写着是从哪个版本更新上来的，并且每个版本列一行它的第一条更新内容的开头一句，一般就是功能的名字（最多 5 个版本），不再只看得到最新那个版本的；“关于与更新”里发现新版本时，也列出从现在的版本到新版本之间每个版本的更新内容。

## 0.38.0

- 五日图最下面也画上成交量柱：横轴每两个点宽一根，把那几分钟的量加起来；每天开盘带着集合竞价的那几根特别高，按大多数柱子的高度顶满，别的柱子看得见。
- README 换上带迷你分时的自选列表和展开详情，加上资金流向和盈亏日历的截图。

## 0.37.0

- 盈亏日历：排序菜单里的“盈亏日历…”（或者盈亏记录下面的“日历”）按月列出每个交易日收盘后记下的今日盈亏，赚（亏）得越多格子颜色越深，下面写着这个月的合计和赚、亏了几天；几种货币分开看，可以往前翻月份。打开“隐藏金额”时格子里只有颜色。

## 0.36.0

- 列表里每一行在现价左边画一条当天的迷你分时，虚线是昨收，一眼看出今天是怎么走的。面板打开时才去取，交易时段内两分钟取一轮，一只一只地取；展开的那只、紧凑列表和场外基金不画，设置的“显示”页里可以关掉。
- 修正自选里只有场外基金时，交易时段里面板上方也写着“A股休市”：基金的净值日期总是前一个交易日，不再拿它来认节假日，这时按交易时间表算。

## 0.35.0

- A 股个股和 ETF 展开后多了“资金”：左边是当天主力（超大单加大单）净流入的逐分钟累计，在 0 上面是净流入、下面是净流出；右边是超大单、大单、中单、小单各自的净流入，下面写着主力流入、流出和前 5 个交易日加起来的主力净流入，鼠标指着时读数里是那一分钟的累计和价格。
- 命令行工具多了 `stox-cli flow`，打印当天的资金流向。
- 场外基金展开后底下一行只写净值日期，不再被右边的按钮挤得显示不全；鼠标停在上面会说明净值每个交易日晚上才更新。

## 0.34.0

- 修正屏幕比较矮时面板超出屏幕：更新后的“已更新”提示、小技巧和展开了分布、盈亏记录的持仓合计加在一起比屏幕还高时，面板下半截跑到屏幕外，底下的设置、退出按钮看不到。现在自选列表压到最矮还放不下时，列表上方的这几张卡片放进一个能滚动的区域，面板总在屏幕里。

## 0.33.0

- 隐藏金额：点持仓合计里“市值”旁边的小眼睛（设置的“显示”页里也有），面板里的市值、盈亏金额和持有数量换成 ****，盈亏比例照常显示；菜单栏的今日盈亏换成比例，收盘小结和止盈止损的通知里也不写金额。给别人看屏幕时用，编辑页和复制出来的表格照常是实际数字。

## 0.32.0

- 可以加场外基金：搜索基金名称、代码，或者输入 `161725.OF`、`jj161725`。列表里是单位净值和日涨跌，展开后是单位净值、累计净值和净值日期（每个交易日晚上更新，没有盘中估值和走势图）；持仓按份额算，今日盈亏按最新一天的净值涨跌算，也能设净值提醒。几台 Mac 用 iCloud 同步时，请都更新到这个版本，旧版本认不出基金，会把它从同步的自选里去掉。

## 0.31.0

- 分时图最下面画上每分钟的成交量，按涨跌上色；鼠标指着时读数里写着那一分钟的量。
- README 换上编辑页（买卖记录、分红送转）和 A 股涨跌榜的截图。
- 命令行工具多了 `stox-cli book`（五档）和 `stox-cli rank`（涨跌榜、行业榜），CI 每次构建都用真实接口跑一遍。

## 0.30.0

- A 股涨跌榜：排序菜单里的“A 股涨跌榜…”列出沪深京 A 股的涨幅榜、跌幅榜和成交额前 20 只，开着时每 30 秒刷新；默认不看新股（N、C 开头的），点一只就加到自选，已经加过的点一下回到列表展开它。
- 涨跌榜里还有“行业”：31 个申万一级行业按涨跌幅排，每个行业写着领涨的那只，点一下把它加到自选。
- 排序菜单里多了“复制盈亏记录”：每个交易日记下的今日盈亏、持仓盈亏和市值复制成表格。

## 0.29.0

- 编辑页“记一笔”记下的买卖会留下记录：列出最近 3 笔，卖出时按当时的成本价算出这一笔赚了多少，记错的可以删掉。持仓合计下面写着今年已实现的盈亏。排序菜单里的“复制买卖记录”把全部记录复制成表格。
- 编辑页可以记分红送转：A 股按公告填“10 派多少、送转多少”，港股、美股填每股派多少。现金分红从成本里扣掉，送转的股加到持有数量里，成本价跟着摊薄；到手的分红也算已实现的盈亏。
- 今天记过买卖的，今日盈亏按券商的算法把它们算进去：今天买的按现价减买入价，今天卖的按卖出价减昨收；今天全部卖掉的那只，卖出的盈亏也还算在今天。
- 填了持仓的，分时图和 K 线上画一条成本线（成本价落在图里时）；K 线上用 B、S 标出记过买入、卖出的那几根，鼠标指着那一根时读数里也写着。设置 → 显示里可以关掉。
- 设置 → 通用里可以打开“创 52 周新高、新低时提醒”：自选里的证券（含指数）当天最高价达到 52 周最高、或者最低价达到 52 周最低时发一条通知，每只每天最多一次。

## 0.28.0

- A 股个股展开后多了“五档”：买一到买五、卖一到卖五的挂单价和挂单量，委比、委差，以及外盘和内盘。新浪备用行情下也有五档。
- 科创板的成交量之前多算了 100 倍（腾讯接口里科创板的量是股，不是手），改正了；K 线读数里科创板的量也按股写。

## 0.27.0

- 最近的提醒：价格提醒、涨跌停、异动和收盘小结都记下来（最多 50 条），从排序菜单的“最近的提醒…”打开，点一条回到列表并展开那一只。
- 持仓多的时候，持仓分布只单独列前 8 只，剩下的合成“其余 N 只”一行。

## 0.26.0

- 盈亏记录：每个交易日收盘后把各市场的持仓盈亏记在这台 Mac 上，持仓合计下面可以展开看最近 20 个交易日的柱子，以及本周、本月加起来赚了多少。一整天没开机的日子没有记录。

## 0.25.0

- 持仓合计下面可以展开“持仓分布”：每只占总市值多少，按市值从大到小，几种货币都有时按汇率折成人民币再比。
- 收盘小结里写上持仓中今天涨得最多、跌得最多的是哪只。
- 复制的持仓表格最后多一列分组。

## 0.24.0

- 设置 → iCloud 同步里多了“备份到文件”：把自选（含分组、持仓、提醒、备注）和设置导出成一个文件，或者从文件导入，可以替换本机的，也可以只添加本机没有的。不开 iCloud 也能备份和搬到另一台 Mac。

## 0.23.0

- 紧凑列表（设置 → 显示 → 行情面板）：每只一行，名称、代码、现价和色块排在一起，自选多时一屏能看到更多。
- 设置里的“菜单栏与颜色”改名叫“显示”，行情面板的开关也在这一页。
- 只看某个市场或持仓时添加了看不到的证券，列表自动回到“全部”，免得以为没加上。

## 0.22.0

- 设置 → 通用 → 价格提醒里可以打开“A 股涨停、跌停时提醒”：自选里的 A 股个股封板时发一条通知，开板再封板当天不再重复。
- 异动提醒（同一个地方，默认关闭）：交易时段里自选里的证券 5 分钟内涨跌超过 1%、2%、3% 或 5% 时提醒，同一只同一个方向 15 分钟内只提醒一次。

## 0.21.0

- 筛选着的时候（某个分组、某个市场）也能拖动排序：只在看得见的几只之间换位置，其他的不动。
- K 线下面淡淡地画着成交量柱，鼠标指着时读数里有那一根的成交量。

## 0.20.0

- 走势图下面标出时间：分时是开盘、午休（美股是中间）和收盘，五日是每天的日期，K 线是头、中、尾三根的日期。
- 分时图和五日图的四个角标出图上最高、最低的价格和相对昨收的涨跌幅，不用指着也知道波动有多大。
- 列表上方筛选着的时候（某个分组、某个市场），上面的持仓合计也只算这些，表头写着筛的是什么。
- 点价格提醒的通知会打开面板并展开那一只；筛选着看不到它时先回到“全部”。

## 0.19.0

- 自选可以分组：右键某只选“分组”，或者在“持仓、提醒与简称”里填一个组名。列表上方的筛选里会列出各个分组，放不下时可以左右滚动；右键分组可以解散。
- 正在看某个分组时，新添加的证券自动放进这个分组。
- 分组编辑页：改组名、一次勾选多只放进分组，也可以解散。从右键分组的“编辑分组…”、右键某只的“分组 → 新建分组…”或者排序菜单里的“新建分组…”打开。
- 分组跟着 iCloud 同步；多台 Mac 同步时请都更新到这个版本，旧版本写入时会丢掉分组。

## 0.18.0

- 个股的分时图上画当天的成交均价（橙色的线），右上角写着最新的均价，鼠标指着时显示那一分钟的均价；五日图上每天各画一段。指数没有均价。设置里“画均线和均价线”可以一起关掉。

## 0.17.0

- 日 K、周 K、月 K 上画 5、10、20 根的均线，图的上方写着均线的值，鼠标指着时是那一根的；均线从图的最左边就有，第一根也有涨跌幅。
- 走势图高了一些，看得更清楚。
- 设置 → 菜单栏与颜色里多了“行情面板”：可以关掉 K 线上的均线和美股盘前盘后价，价格闪动的开关也挪到了这里。
- 自选里美股个股多时，盘前盘后价按每只 2 秒放慢刷新，免得请求太密。

## 0.16.0

- 美股个股不在常规交易时段时显示盘前盘后价：列表里代码旁边是“盘后 +0.12%”，涨跌相对收盘价，详情里有价格；常规交易时段里不显示。
- 自选删空以后，空列表里可以一键加回常用指数。
- 更新后面板上方的“已更新到 x.y.z”直接列出这个版本更新了什么。
- 修正美股盘前时日 K 上会多出一根今天的平线。

## 0.15.0

- 排序多了“持仓盈亏从高到低”，没有持仓的排在最后。
- 读屏软件念走势图时会带上这一段的涨跌。

## 0.14.0

- 菜单栏可以设成休市时只显示图标，开盘（包括美股盘前）后自动恢复。
- 排序菜单里可以复制持仓表格，直接粘贴到 Numbers、Excel。
- 筛选时面板底部写着“只看港股”这样的提示，不再说可以拖动排序。

## 0.13.0

- 自选列表上方可以按市场或持仓筛选：全部、A股、港股、美股、持仓，只显示自选里有的；键盘选择也跟着筛选走。
- 发布说明和“关于与更新”页先写这个版本更新了什么，安装步骤放在后面。

## 0.12.0

- 编辑持仓时可以按成交“记一笔”：买入自动按加权平均重新算成本价，卖出只减数量，全部卖出就清掉持仓。
- 收盘小结（设置 → 通用 → 价格提醒里打开）：有持仓的市场收盘后发一条今日盈亏、持仓盈亏和市值的通知。

## 0.11.0

- 走势图多了“五日”：最近五个交易日的分时连在一起，鼠标指着显示那一天的日期、时刻和涨跌幅。

## 0.10.0

- 填了持仓的可以设置止盈止损：持仓盈利或亏损达到多少比例时提醒。
- 排序菜单里可以一键复制全部代码，粘贴到另一台 Mac 的搜索框就能全部加回来。

## 0.9.0

- 腾讯的行情接口取不到时自动改用新浪财经的行情，恢复后切回，面板底部会标出来。
- 搜索结果直接显示现价和涨跌幅，手输的代码查不到行情时会提示。

## 0.8.0

- 人民币、港币、美元都有持仓时，按汇率折成人民币再合计一行，菜单栏的今日盈亏也合成一个数。
- 点列表右边的色块，在涨跌幅、涨跌额、总市值之间切换。

## 0.7.0

- 走势图可以在分时、日 K、周 K、月 K 之间切换，鼠标移上去显示价格或开高低收。
- 键盘操作：↑ ↓ 选择，回车添加或展开，← → 切换走势图。

## 0.6.0

- 面板可以钉住成悬浮窗，拖到任何位置。
- 每只可以写备注；菜单栏可以显示今日盈亏。

## 0.5.0

- 列表可以按涨幅、跌幅排序，价格变动时闪一下。
- 第一次使用的小提示、更新后的提示、读屏软件支持；屏幕矮时面板不再盖住菜单栏。

## 0.4.0

- 展开后的分时图。
- 全局快捷键可以在设置里改。

## 0.3.0

- 持仓与盈亏，列表上方按币种合计。
- 详情里更多行情数据；一次粘贴多个代码批量添加；面板可以单独设浅色或深色。

## 0.2.0

- iCloud 同步、检查更新和一键更新。
- 右键单击菜单栏图标隐藏行情；“不显示红绿”配色；玻璃风格和独立的设置窗口。

## 0.1.0

- 第一个版本：菜单栏行情、自选列表、搜索添加、价格提醒。
