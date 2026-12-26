public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsDeclaredAgePref: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyActorDefsDeclaredAgePref.TypeValue
        @Named("isOverAge13")
        public var isOverAge13: Bool?
        @Named("isOverAge16")
        public var isOverAge16: Bool?
        @Named("isOverAge18")
        public var isOverAge18: Bool?

        public init(isOverAge13: Bool? = nil, isOverAge16: Bool? = nil, isOverAge18: Bool? = nil) {
            self.isOverAge13 = isOverAge13
            self.isOverAge16 = isOverAge16
            self.isOverAge18 = isOverAge18
            self.type = .appBskyActorDefsDeclaredAgePref
        }

        private init(type: Bluesky.AppBskyActorDefsDeclaredAgePref.TypeValue, isOverAge13: Bool?, isOverAge16: Bool?, isOverAge18: Bool?) {
            self.type = type
            self.isOverAge13 = isOverAge13
            self.isOverAge16 = isOverAge16
            self.isOverAge18 = isOverAge18
        }
    }
}

extension Bluesky.AppBskyActorDefsDeclaredAgePref.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyActorDefsDeclaredAgePref {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyActorDefsDeclaredAgePref = "app.bsky.actor.defs#declaredAgePref"
    }
}
