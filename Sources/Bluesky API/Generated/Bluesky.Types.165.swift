import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventComment: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var comment: String?
        public var sticky: Bool?

        public init(type: String, comment: String? = nil, sticky: Bool? = nil) {
            self.type = type
            self.comment = comment
            self.sticky = sticky
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventLabel: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        @Named("createLabelVals")
        public var createLabelVals: [String]
        @Named("negateLabelVals")
        public var negateLabelVals: [String]
        public var comment: String?
        @Named("durationInHours")
        public var durationInHours: Int64?

        public init(type: String, createLabelVals: [String], negateLabelVals: [String], comment: String? = nil, durationInHours: Int64? = nil) {
            self.type = type
            self.createLabelVals = createLabelVals
            self.negateLabelVals = negateLabelVals
            self.comment = comment
            self.durationInHours = durationInHours
        }
    }
}
