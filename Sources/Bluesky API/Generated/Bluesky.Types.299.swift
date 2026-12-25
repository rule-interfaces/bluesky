import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedDefsThreadItemBlocked: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var author: Bluesky.AppBskyFeedDefsBlockedAuthor

        public init(type: String, author: Bluesky.AppBskyFeedDefsBlockedAuthor) {
            self.type = type
            self.author = author
        }
    }
}
