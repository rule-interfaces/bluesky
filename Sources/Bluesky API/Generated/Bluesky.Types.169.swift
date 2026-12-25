import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventReverseTakedown: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var comment: String?
        public var policies: [String]?
        @Named("severityLevel")
        public var severityLevel: String?
        @Named("strikeCount")
        public var strikeCount: Int64?
        @Named("strikeExpiresAt")
        public var strikeExpiresAt: String?

        public init(type: String, comment: String? = nil, policies: [String]? = nil, severityLevel: String? = nil, strikeCount: Int64? = nil, strikeExpiresAt: String? = nil) {
            self.type = type
            self.comment = comment
            self.policies = policies
            self.severityLevel = severityLevel
            self.strikeCount = strikeCount
            self.strikeExpiresAt = strikeExpiresAt
        }
    }
}
