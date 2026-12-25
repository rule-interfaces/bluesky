import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventMute: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        @Named("durationInHours")
        public var durationInHours: Int64
        public var comment: String?

        public init(type: String, durationInHours: Int64, comment: String? = nil) {
            self.type = type
            self.durationInHours = durationInHours
            self.comment = comment
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventUnmute: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var comment: String?

        public init(type: String, comment: String? = nil) {
            self.type = type
            self.comment = comment
        }
    }
}
