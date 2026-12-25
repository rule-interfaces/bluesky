import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsScheduleTakedownEvent: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var comment: String?
        @Named("executeAt")
        public var executeAt: String?
        @Named("executeAfter")
        public var executeAfter: String?
        @Named("executeUntil")
        public var executeUntil: String?

        public init(type: String, comment: String? = nil, executeAt: String? = nil, executeAfter: String? = nil, executeUntil: String? = nil) {
            self.type = type
            self.comment = comment
            self.executeAt = executeAt
            self.executeAfter = executeAfter
            self.executeUntil = executeUntil
        }
    }
}
