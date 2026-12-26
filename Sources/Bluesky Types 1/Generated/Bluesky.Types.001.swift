public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsAdultContentPref: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyActorDefsAdultContentPref.TypeValue
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
            self.type = .appBskyActorDefsAdultContentPref
        }

        private init(type: Bluesky.AppBskyActorDefsAdultContentPref.TypeValue, enabled: Bool) {
            self.type = type
            self.enabled = enabled
        }
    }
}

extension Bluesky.AppBskyActorDefsAdultContentPref.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyActorDefsAdultContentPref {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyActorDefsAdultContentPref = "app.bsky.actor.defs#adultContentPref"
    }
}
