public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsVerificationPrefs: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyActorDefsVerificationPrefs.TypeValue
        @Named("hideBadges")
        public var hideBadges: Bool?

        public init(hideBadges: Bool? = nil) {
            self.hideBadges = hideBadges
            self.type = .appBskyActorDefsVerificationPrefs
        }

        private init(type: Bluesky.AppBskyActorDefsVerificationPrefs.TypeValue, hideBadges: Bool?) {
            self.type = type
            self.hideBadges = hideBadges
        }
    }
}

extension Bluesky.AppBskyActorDefsVerificationPrefs.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyActorDefsVerificationPrefs {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyActorDefsVerificationPrefs = "app.bsky.actor.defs#verificationPrefs"
    }
}
