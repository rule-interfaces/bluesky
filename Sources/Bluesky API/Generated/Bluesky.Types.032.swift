import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsNotFoundPost: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var uri: String
        @Named("notFound")
        public var notFound: Bool

        public init(type: String, uri: String, notFound: Bool) {
            self.type = type
            self.uri = uri
            self.notFound = notFound
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsBlockedPost: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var uri: String
        public var blocked: Bool
        public var author: Bluesky.AppBskyFeedDefsBlockedAuthor

        public init(type: String, uri: String, blocked: Bool, author: Bluesky.AppBskyFeedDefsBlockedAuthor) {
            self.type = type
            self.uri = uri
            self.blocked = blocked
            self.author = author
        }
    }
}
