import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventEmail: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        @Named("subjectLine")
        public var subjectLine: String
        public var content: String?
        public var comment: String?
        public var policies: [String]?
        @Named("severityLevel")
        public var severityLevel: String?
        @Named("strikeCount")
        public var strikeCount: Int64?
        @Named("strikeExpiresAt")
        public var strikeExpiresAt: String?
        @Named("isDelivered")
        public var isDelivered: Bool?

        public init(
            type: String,
            subjectLine: String,
            content: String? = nil,
            comment: String? = nil,
            policies: [String]? = nil,
            severityLevel: String? = nil,
            strikeCount: Int64? = nil,
            strikeExpiresAt: String? = nil,
            isDelivered: Bool? = nil
        ) {
            self.type = type
            self.subjectLine = subjectLine
            self.content = content
            self.comment = comment
            self.policies = policies
            self.severityLevel = severityLevel
            self.strikeCount = strikeCount
            self.strikeExpiresAt = strikeExpiresAt
            self.isDelivered = isDelivered
        }
    }
}
