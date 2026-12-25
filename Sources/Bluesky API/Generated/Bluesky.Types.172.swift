import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventDivert: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var comment: String?

        public init(type: String, comment: String? = nil) {
            self.type = type
            self.comment = comment
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventTag: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var add: [String]
        public var remove: [String]
        public var comment: String?
        @Named("durationInHours")
        public var durationInHours: Int64?

        public init(type: String, add: [String], remove: [String], comment: String? = nil, durationInHours: Int64? = nil) {
            self.type = type
            self.add = add
            self.remove = remove
            self.comment = comment
            self.durationInHours = durationInHours
        }
    }
}
