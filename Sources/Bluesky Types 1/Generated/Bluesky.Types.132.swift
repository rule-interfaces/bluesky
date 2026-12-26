public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventPriorityScore: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsModEventPriorityScore.TypeValue
        public var score: Int64
        public var comment: String?

        public init(score: Int64, comment: String? = nil) {
            self.score = score
            self.comment = comment
            self.type = .toolsOzoneModerationDefsModEventPriorityScore
        }

        private init(type: Bluesky.ToolsOzoneModerationDefsModEventPriorityScore.TypeValue, score: Int64, comment: String?) {
            self.type = type
            self.score = score
            self.comment = comment
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsModEventPriorityScore.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsModEventPriorityScore {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsModEventPriorityScore = "tools.ozone.moderation.defs#modEventPriorityScore"
    }
}
