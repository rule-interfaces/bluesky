import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsViewerState: Hashable, Sendable, JSON.Coded {
        public var muted: Bool?
        @Named("mutedOnlyReposts")
        public var mutedOnlyReposts: Bool?
        @Named("mutedOnlyQuoteposts")
        public var mutedOnlyQuoteposts: Bool?
        @Named("mutedByList")
        public var mutedByList: Bluesky.AppBskyGraphDefsListViewBasic?
        @Named("blockedBy")
        public var blockedBy: Bool?
        public var blocking: String?
        @Named("blockingByList")
        public var blockingByList: Bluesky.AppBskyGraphDefsListViewBasic?
        public var following: String?
        @Named("followedBy")
        public var followedBy: String?
        @Named("knownFollowers")
        public var knownFollowers: Bluesky.AppBskyActorDefsKnownFollowers?
        @Named("activitySubscription")
        public var activitySubscription: Bluesky.AppBskyNotificationDefsActivitySubscription?

        public init(
            muted: Bool? = nil,
            mutedOnlyReposts: Bool? = nil,
            mutedOnlyQuoteposts: Bool? = nil,
            mutedByList: Bluesky.AppBskyGraphDefsListViewBasic? = nil,
            blockedBy: Bool? = nil,
            blocking: String? = nil,
            blockingByList: Bluesky.AppBskyGraphDefsListViewBasic? = nil,
            following: String? = nil,
            followedBy: String? = nil,
            knownFollowers: Bluesky.AppBskyActorDefsKnownFollowers? = nil,
            activitySubscription: Bluesky.AppBskyNotificationDefsActivitySubscription? = nil
        ) {
            self.muted = muted
            self.mutedOnlyReposts = mutedOnlyReposts
            self.mutedOnlyQuoteposts = mutedOnlyQuoteposts
            self.mutedByList = mutedByList
            self.blockedBy = blockedBy
            self.blocking = blocking
            self.blockingByList = blockingByList
            self.following = following
            self.followedBy = followedBy
            self.knownFollowers = knownFollowers
            self.activitySubscription = activitySubscription
        }
    }
}
