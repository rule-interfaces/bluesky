public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedDefsThreadItemNoUnauthenticated: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyUnspeccedDefsThreadItemNoUnauthenticated.TypeValue

        public init() {
            self.type = .appBskyUnspeccedDefsThreadItemNoUnauthenticated
        }

        private init(type: Bluesky.AppBskyUnspeccedDefsThreadItemNoUnauthenticated.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.AppBskyUnspeccedDefsThreadItemNoUnauthenticated.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyUnspeccedDefsThreadItemNoUnauthenticated {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyUnspeccedDefsThreadItemNoUnauthenticated = "app.bsky.unspecced.defs#threadItemNoUnauthenticated"
    }
}
