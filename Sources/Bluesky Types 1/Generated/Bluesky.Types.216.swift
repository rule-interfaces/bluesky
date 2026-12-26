public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedDefsThreadItemNotFound: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyUnspeccedDefsThreadItemNotFound.TypeValue

        public init() {
            self.type = .appBskyUnspeccedDefsThreadItemNotFound
        }

        private init(type: Bluesky.AppBskyUnspeccedDefsThreadItemNotFound.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.AppBskyUnspeccedDefsThreadItemNotFound.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyUnspeccedDefsThreadItemNotFound {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyUnspeccedDefsThreadItemNotFound = "app.bsky.unspecced.defs#threadItemNotFound"
    }
}
