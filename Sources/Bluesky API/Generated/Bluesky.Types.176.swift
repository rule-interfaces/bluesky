import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventPriorityScore: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var score: Int64
        public var comment: String?

        public init(type: String, score: Int64, comment: String? = nil) {
            self.type = type
            self.score = score
            self.comment = comment
        }
    }
}
