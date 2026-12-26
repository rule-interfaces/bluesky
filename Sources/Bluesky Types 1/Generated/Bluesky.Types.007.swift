public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsFeedViewPref: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyActorDefsFeedViewPref.TypeValue
        public var feed: String
        @Named("hideReplies")
        public var hideReplies: Bool?
        @Named("hideRepliesByUnfollowed")
        public var hideRepliesByUnfollowed: Bool?
        @Named("hideRepliesByLikeCount")
        public var hideRepliesByLikeCount: Int64?
        @Named("hideReposts")
        public var hideReposts: Bool?
        @Named("hideQuotePosts")
        public var hideQuotePosts: Bool?

        public init(feed: String, hideReplies: Bool? = nil, hideRepliesByUnfollowed: Bool? = nil, hideRepliesByLikeCount: Int64? = nil, hideReposts: Bool? = nil, hideQuotePosts: Bool? = nil) {
            self.feed = feed
            self.hideReplies = hideReplies
            self.hideRepliesByUnfollowed = hideRepliesByUnfollowed
            self.hideRepliesByLikeCount = hideRepliesByLikeCount
            self.hideReposts = hideReposts
            self.hideQuotePosts = hideQuotePosts
            self.type = .appBskyActorDefsFeedViewPref
        }

        private init(
            type: Bluesky.AppBskyActorDefsFeedViewPref.TypeValue,
            feed: String,
            hideReplies: Bool?,
            hideRepliesByUnfollowed: Bool?,
            hideRepliesByLikeCount: Int64?,
            hideReposts: Bool?,
            hideQuotePosts: Bool?
        ) {
            self.type = type
            self.feed = feed
            self.hideReplies = hideReplies
            self.hideRepliesByUnfollowed = hideRepliesByUnfollowed
            self.hideRepliesByLikeCount = hideRepliesByLikeCount
            self.hideReposts = hideReposts
            self.hideQuotePosts = hideQuotePosts
        }
    }
}

extension Bluesky.AppBskyActorDefsFeedViewPref.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyActorDefsFeedViewPref {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyActorDefsFeedViewPref = "app.bsky.actor.defs#feedViewPref"
    }
}
