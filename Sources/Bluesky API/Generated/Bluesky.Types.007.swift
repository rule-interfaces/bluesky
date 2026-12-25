import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsBskyAppStatePref: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        @Named("activeProgressGuide")
        public var activeProgressGuide: Bluesky.AppBskyActorDefsBskyAppProgressGuide?
        @Named("hidePostViewCounts")
        public var hidePostViewCounts: Bool?
        @Named("isBetaUser")
        public var isBetaUser: Bool?
        @Named("queuedNudges")
        public var queuedNudges: [String]?
        public var nuxs: [Bluesky.AppBskyActorDefsNux]?

        public init(
            type: String,
            activeProgressGuide: Bluesky.AppBskyActorDefsBskyAppProgressGuide? = nil,
            hidePostViewCounts: Bool? = nil,
            isBetaUser: Bool? = nil,
            queuedNudges: [String]? = nil,
            nuxs: [Bluesky.AppBskyActorDefsNux]? = nil
        ) {
            self.type = type
            self.activeProgressGuide = activeProgressGuide
            self.hidePostViewCounts = hidePostViewCounts
            self.isBetaUser = isBetaUser
            self.queuedNudges = queuedNudges
            self.nuxs = nuxs
        }
    }
}
