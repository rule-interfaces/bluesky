import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventMuteReporter: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var comment: String?
        @Named("durationInHours")
        public var durationInHours: Int64?

        public init(type: String, comment: String? = nil, durationInHours: Int64? = nil) {
            self.type = type
            self.comment = comment
            self.durationInHours = durationInHours
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventUnmuteReporter: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var comment: String?

        public init(type: String, comment: String? = nil) {
            self.type = type
            self.comment = comment
        }
    }
}
