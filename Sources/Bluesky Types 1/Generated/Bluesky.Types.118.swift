public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventLabel: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsModEventLabel.TypeValue
        @Named("createLabelVals")
        public var createLabelVals: [String]
        @Named("negateLabelVals")
        public var negateLabelVals: [String]
        public var comment: String?
        @Named("durationInHours")
        public var durationInHours: Int64?

        public init(createLabelVals: [String], negateLabelVals: [String], comment: String? = nil, durationInHours: Int64? = nil) {
            self.createLabelVals = createLabelVals
            self.negateLabelVals = negateLabelVals
            self.comment = comment
            self.durationInHours = durationInHours
            self.type = .toolsOzoneModerationDefsModEventLabel
        }

        private init(type: Bluesky.ToolsOzoneModerationDefsModEventLabel.TypeValue, createLabelVals: [String], negateLabelVals: [String], comment: String?, durationInHours: Int64?) {
            self.type = type
            self.createLabelVals = createLabelVals
            self.negateLabelVals = negateLabelVals
            self.comment = comment
            self.durationInHours = durationInHours
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsModEventLabel.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsModEventLabel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsModEventLabel = "tools.ozone.moderation.defs#modEventLabel"
    }
}
