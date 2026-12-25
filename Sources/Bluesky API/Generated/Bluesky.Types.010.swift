import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsVerificationPrefs: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        @Named("hideBadges")
        public var hideBadges: Bool?

        public init(type: String, hideBadges: Bool? = nil) {
            self.type = type
            self.hideBadges = hideBadges
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsLiveEventPreferences: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        @Named("hiddenFeedIds")
        public var hiddenFeedIds: [String]?
        @Named("hideAllFeeds")
        public var hideAllFeeds: Bool?

        public init(type: String, hiddenFeedIds: [String]? = nil, hideAllFeeds: Bool? = nil) {
            self.type = type
            self.hiddenFeedIds = hiddenFeedIds
            self.hideAllFeeds = hideAllFeeds
        }
    }
}
