public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedDefsThreadItemBlocked: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyUnspeccedDefsThreadItemBlocked.TypeValue
        public var author: Bluesky.AppBskyFeedDefsBlockedAuthor

        public init(author: Bluesky.AppBskyFeedDefsBlockedAuthor) {
            self.author = author
            self.type = .appBskyUnspeccedDefsThreadItemBlocked
        }

        private init(type: Bluesky.AppBskyUnspeccedDefsThreadItemBlocked.TypeValue, author: Bluesky.AppBskyFeedDefsBlockedAuthor) {
            self.type = type
            self.author = author
        }
    }
}

extension Bluesky.AppBskyUnspeccedDefsThreadItemBlocked.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyUnspeccedDefsThreadItemBlocked {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyUnspeccedDefsThreadItemBlocked = "app.bsky.unspecced.defs#threadItemBlocked"
    }
}
