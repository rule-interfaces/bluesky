public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventReverseTakedown: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsModEventReverseTakedown.TypeValue
        public var comment: String?
        public var policies: [String]?
        @Named("severityLevel")
        public var severityLevel: String?
        @Named("strikeCount")
        public var strikeCount: Int64?
        @Named("strikeExpiresAt")
        public var strikeExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(comment: String? = nil, policies: [String]? = nil, severityLevel: String? = nil, strikeCount: Int64? = nil, strikeExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.comment = comment
            self.policies = policies
            self.severityLevel = severityLevel
            self.strikeCount = strikeCount
            self.strikeExpiresAt = strikeExpiresAt
            self.type = .toolsOzoneModerationDefsModEventReverseTakedown
        }

        private init(
            type: Bluesky.ToolsOzoneModerationDefsModEventReverseTakedown.TypeValue,
            comment: String?,
            policies: [String]?,
            severityLevel: String?,
            strikeCount: Int64?,
            strikeExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.comment = comment
            self.policies = policies
            self.severityLevel = severityLevel
            self.strikeCount = strikeCount
            self.strikeExpiresAt = strikeExpiresAt
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsModEventReverseTakedown.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsModEventReverseTakedown {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsModEventReverseTakedown = "tools.ozone.moderation.defs#modEventReverseTakedown"
    }
}
