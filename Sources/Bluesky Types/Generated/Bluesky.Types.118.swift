public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types_1
public import Coder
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
        public var blocking: Coder::Coder.Text<Bluesky.ATProtocol.URI>?
        @Named("blockingByList")
        public var blockingByList: Bluesky.AppBskyGraphDefsListViewBasic?
        public var following: Coder::Coder.Text<Bluesky.ATProtocol.URI>?
        @Named("followedBy")
        public var followedBy: Coder::Coder.Text<Bluesky.ATProtocol.URI>?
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
            blocking: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil,
            blockingByList: Bluesky.AppBskyGraphDefsListViewBasic? = nil,
            following: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil,
            followedBy: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil,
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
