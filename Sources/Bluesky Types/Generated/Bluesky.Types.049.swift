public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types_1
public import Coder
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetPostThreadV2ThreadItem: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var depth: Int64
        public var value: Bluesky.AppBskyUnspeccedGetPostThreadV2ThreadItem.Value

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, depth: Int64, value: Bluesky.AppBskyUnspeccedGetPostThreadV2ThreadItem.Value) {
            self.uri = uri
            self.depth = depth
            self.value = value
        }
    }
}

extension Bluesky.AppBskyUnspeccedGetPostThreadV2ThreadItem.Value {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("app.bsky.unspecced.defs#threadItemPost") {
                    return .appBskyUnspeccedDefsThreadItemPost(try Bluesky.AppBskyUnspeccedDefsThreadItemPost.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.unspecced.defs#threadItemBlocked") {
                    return .appBskyUnspeccedDefsThreadItemBlocked(try Bluesky.AppBskyUnspeccedDefsThreadItemBlocked.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.unspecced.defs#threadItemNoUnauthenticated") {
                    return .appBskyUnspeccedDefsThreadItemNoUnauthenticated(try Bluesky.AppBskyUnspeccedDefsThreadItemNoUnauthenticated.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.unspecced.defs#threadItemNotFound") {
                    return .appBskyUnspeccedDefsThreadItemNotFound(try Bluesky.AppBskyUnspeccedDefsThreadItemNotFound.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appBskyUnspeccedDefsThreadItemPost(let value): try Bluesky.AppBskyUnspeccedDefsThreadItemPost.coder.json(value)
                case .appBskyUnspeccedDefsThreadItemNoUnauthenticated(let value): try Bluesky.AppBskyUnspeccedDefsThreadItemNoUnauthenticated.coder.json(value)
                case .appBskyUnspeccedDefsThreadItemNotFound(let value): try Bluesky.AppBskyUnspeccedDefsThreadItemNotFound.coder.json(value)
                case .appBskyUnspeccedDefsThreadItemBlocked(let value): try Bluesky.AppBskyUnspeccedDefsThreadItemBlocked.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Bluesky.AppBskyUnspeccedGetPostThreadV2ThreadItem {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case appBskyUnspeccedDefsThreadItemPost(Bluesky.AppBskyUnspeccedDefsThreadItemPost)
        indirect case appBskyUnspeccedDefsThreadItemNoUnauthenticated(Bluesky.AppBskyUnspeccedDefsThreadItemNoUnauthenticated)
        indirect case appBskyUnspeccedDefsThreadItemNotFound(Bluesky.AppBskyUnspeccedDefsThreadItemNotFound)
        indirect case appBskyUnspeccedDefsThreadItemBlocked(Bluesky.AppBskyUnspeccedDefsThreadItemBlocked)
        case other(JSON)
    }
}
