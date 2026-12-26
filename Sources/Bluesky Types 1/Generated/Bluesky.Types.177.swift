public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsProfileAssociated: Hashable, Sendable, JSON.Coded {
        public var lists: Int64?
        public var feedgens: Int64?
        @Named("starterPacks")
        public var starterPacks: Int64?
        public var labeler: Bool?
        public var chat: Bluesky.AppBskyActorDefsProfileAssociatedChat?
        @Named("activitySubscription")
        public var activitySubscription: Bluesky.AppBskyActorDefsProfileAssociatedActivitySubscription?
        public var germ: Bluesky.AppBskyActorDefsProfileAssociatedGerm?

        public init(
            lists: Int64? = nil,
            feedgens: Int64? = nil,
            starterPacks: Int64? = nil,
            labeler: Bool? = nil,
            chat: Bluesky.AppBskyActorDefsProfileAssociatedChat? = nil,
            activitySubscription: Bluesky.AppBskyActorDefsProfileAssociatedActivitySubscription? = nil,
            germ: Bluesky.AppBskyActorDefsProfileAssociatedGerm? = nil
        ) {
            self.lists = lists
            self.feedgens = feedgens
            self.starterPacks = starterPacks
            self.labeler = labeler
            self.chat = chat
            self.activitySubscription = activitySubscription
            self.germ = germ
        }
    }
}
