public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsBskyAppStatePref: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyActorDefsBskyAppStatePref.TypeValue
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
            activeProgressGuide: Bluesky.AppBskyActorDefsBskyAppProgressGuide? = nil,
            hidePostViewCounts: Bool? = nil,
            isBetaUser: Bool? = nil,
            queuedNudges: [String]? = nil,
            nuxs: [Bluesky.AppBskyActorDefsNux]? = nil
        ) {
            self.activeProgressGuide = activeProgressGuide
            self.hidePostViewCounts = hidePostViewCounts
            self.isBetaUser = isBetaUser
            self.queuedNudges = queuedNudges
            self.nuxs = nuxs
            self.type = .appBskyActorDefsBskyAppStatePref
        }

        private init(
            type: Bluesky.AppBskyActorDefsBskyAppStatePref.TypeValue,
            activeProgressGuide: Bluesky.AppBskyActorDefsBskyAppProgressGuide?,
            hidePostViewCounts: Bool?,
            isBetaUser: Bool?,
            queuedNudges: [String]?,
            nuxs: [Bluesky.AppBskyActorDefsNux]?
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

extension Bluesky.AppBskyActorDefsBskyAppStatePref.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyActorDefsBskyAppStatePref {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyActorDefsBskyAppStatePref = "app.bsky.actor.defs#bskyAppStatePref"
    }
}
