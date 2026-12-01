import Foundation

/// 外部链接只接受已知命令和证券代码，不转交任意URL或脚本。
public enum StoxLink: Equatable, Sendable {
    case show
    case add(Symbol)
    case quote(Symbol)
    /// 小组件点击：带一只能识别的证券时定位到它，否则只打开面板。
    case widget(Symbol?)

    public init?(_ url: URL) {
        guard url.absoluteString.utf8.count <= 4096,
              let parts = URLComponents(url: url, resolvingAgainstBaseURL: false),
              parts.scheme?.lowercased() == "stox", parts.user == nil, parts.password == nil,
              parts.port == nil, parts.fragment == nil, parts.path.isEmpty || parts.path == "/" else { return nil }
        let query = parts.queryItems ?? []
        switch parts.host?.lowercased() {
        case "show":
            guard query.isEmpty else { return nil }
            self = .show
        case "add", "quote":
            guard query.count == 1, query[0].name == "code", let code = query[0].value,
                  !code.isEmpty, code.utf8.count <= 64,
                  !code.unicodeScalars.contains(where: CharacterSet.controlCharacters.contains),
                  let symbol = SymbolInput.parse(code) else { return nil }
            self = parts.host?.lowercased() == "add" ? .add(symbol) : .quote(symbol)
        case "widget":
            let symbols = query.filter { $0.name == "symbol" }
            self = .widget(symbols.count == 1 ? symbols[0].value.flatMap { Symbol($0) } : nil)
        default: return nil
        }
    }
}
