import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsPersonalDetailsPref: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        @Named("birthDate")
        public var birthDate: String?

        public init(type: String, birthDate: String? = nil) {
            self.type = type
            self.birthDate = birthDate
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsDeclaredAgePref: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        @Named("isOverAge13")
        public var isOverAge13: Bool?
        @Named("isOverAge16")
        public var isOverAge16: Bool?
        @Named("isOverAge18")
        public var isOverAge18: Bool?

        public init(type: String, isOverAge13: Bool? = nil, isOverAge16: Bool? = nil, isOverAge18: Bool? = nil) {
            self.type = type
            self.isOverAge13 = isOverAge13
            self.isOverAge16 = isOverAge16
            self.isOverAge18 = isOverAge18
        }
    }
}
