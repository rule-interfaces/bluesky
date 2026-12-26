public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationScheduleActionTakedown: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationScheduleActionTakedown.TypeValue
        public var comment: String?
        @Named("durationInHours")
        public var durationInHours: Int64?
        @Named("acknowledgeAccountSubjects")
        public var acknowledgeAccountSubjects: Bool?
        public var policies: [String]?
        @Named("severityLevel")
        public var severityLevel: String?
        @Named("strikeCount")
        public var strikeCount: Int64?
        @Named("strikeExpiresAt")
        public var strikeExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("emailContent")
        public var emailContent: String?
        @Named("emailSubject")
        public var emailSubject: String?

        public init(
            comment: String? = nil,
            durationInHours: Int64? = nil,
            acknowledgeAccountSubjects: Bool? = nil,
            policies: [String]? = nil,
            severityLevel: String? = nil,
            strikeCount: Int64? = nil,
            strikeExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            emailContent: String? = nil,
            emailSubject: String? = nil
        ) {
            self.comment = comment
            self.durationInHours = durationInHours
            self.acknowledgeAccountSubjects = acknowledgeAccountSubjects
            self.policies = policies
            self.severityLevel = severityLevel
            self.strikeCount = strikeCount
            self.strikeExpiresAt = strikeExpiresAt
            self.emailContent = emailContent
            self.emailSubject = emailSubject
            self.type = .toolsOzoneModerationScheduleActionTakedown
        }

        private init(
            type: Bluesky.ToolsOzoneModerationScheduleActionTakedown.TypeValue,
            comment: String?,
            durationInHours: Int64?,
            acknowledgeAccountSubjects: Bool?,
            policies: [String]?,
            severityLevel: String?,
            strikeCount: Int64?,
            strikeExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            emailContent: String?,
            emailSubject: String?
        ) {
            self.type = type
            self.comment = comment
            self.durationInHours = durationInHours
            self.acknowledgeAccountSubjects = acknowledgeAccountSubjects
            self.policies = policies
            self.severityLevel = severityLevel
            self.strikeCount = strikeCount
            self.strikeExpiresAt = strikeExpiresAt
            self.emailContent = emailContent
            self.emailSubject = emailSubject
        }
    }
}

extension Bluesky.ToolsOzoneModerationScheduleActionTakedown.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationScheduleActionTakedown {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationScheduleActionTakedown = "tools.ozone.moderation.scheduleAction#takedown"
    }
}
