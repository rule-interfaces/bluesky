public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventEmail: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsModEventEmail.TypeValue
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
        public var strikeExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("isDelivered")
        public var isDelivered: Bool?

        public init(
            subjectLine: String,
            content: String? = nil,
            comment: String? = nil,
            policies: [String]? = nil,
            severityLevel: String? = nil,
            strikeCount: Int64? = nil,
            strikeExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isDelivered: Bool? = nil
        ) {
            self.subjectLine = subjectLine
            self.content = content
            self.comment = comment
            self.policies = policies
            self.severityLevel = severityLevel
            self.strikeCount = strikeCount
            self.strikeExpiresAt = strikeExpiresAt
            self.isDelivered = isDelivered
            self.type = .toolsOzoneModerationDefsModEventEmail
        }

        private init(
            type: Bluesky.ToolsOzoneModerationDefsModEventEmail.TypeValue,
            subjectLine: String,
            content: String?,
            comment: String?,
            policies: [String]?,
            severityLevel: String?,
            strikeCount: Int64?,
            strikeExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            isDelivered: Bool?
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

extension Bluesky.ToolsOzoneModerationDefsModEventEmail.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsModEventEmail {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsModEventEmail = "tools.ozone.moderation.defs#modEventEmail"
    }
}
