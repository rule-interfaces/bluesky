import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationScheduleActionTakedown: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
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
        public var strikeExpiresAt: String?
        @Named("emailContent")
        public var emailContent: String?
        @Named("emailSubject")
        public var emailSubject: String?

        public init(
            type: String,
            comment: String? = nil,
            durationInHours: Int64? = nil,
            acknowledgeAccountSubjects: Bool? = nil,
            policies: [String]? = nil,
            severityLevel: String? = nil,
            strikeCount: Int64? = nil,
            strikeExpiresAt: String? = nil,
            emailContent: String? = nil,
            emailSubject: String? = nil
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
