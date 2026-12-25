import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsViewerState: Hashable, Sendable, JSON.Coded {
        public var repost: String?
        public var like: String?
        public var bookmarked: Bool?
        @Named("threadMuted")
        public var threadMuted: Bool?
        @Named("replyDisabled")
        public var replyDisabled: Bool?
        @Named("embeddingDisabled")
        public var embeddingDisabled: Bool?
        public var pinned: Bool?
        @Named("knownLikers")
        public var knownLikers: Bluesky.AppBskyFeedDefsKnownLikers?

        public init(
            repost: String? = nil,
            like: String? = nil,
            bookmarked: Bool? = nil,
            threadMuted: Bool? = nil,
            replyDisabled: Bool? = nil,
            embeddingDisabled: Bool? = nil,
            pinned: Bool? = nil,
            knownLikers: Bluesky.AppBskyFeedDefsKnownLikers? = nil
        ) {
            self.repost = repost
            self.like = like
            self.bookmarked = bookmarked
            self.threadMuted = threadMuted
            self.replyDisabled = replyDisabled
            self.embeddingDisabled = embeddingDisabled
            self.pinned = pinned
            self.knownLikers = knownLikers
        }
    }
}
