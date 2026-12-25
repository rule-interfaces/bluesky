import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventReport: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        @Named("reportType")
        public var reportType: Bluesky.ToolsOzoneModerationDefsModEventReport.ReportType
        @Named("appealSubmittedBy")
        public var appealSubmittedBy: String?
        @Named("appealActionType")
        public var appealActionType: String?
        @Named("appealActionId")
        public var appealActionId: Int64?
        @Named("appealLabel")
        public var appealLabel: String?
        public var comment: String?
        @Named("isReporterMuted")
        public var isReporterMuted: Bool?

        public init(
            type: String,
            reportType: Bluesky.ToolsOzoneModerationDefsModEventReport.ReportType,
            appealSubmittedBy: String? = nil,
            appealActionType: String? = nil,
            appealActionId: Int64? = nil,
            appealLabel: String? = nil,
            comment: String? = nil,
            isReporterMuted: Bool? = nil
        ) {
            self.type = type
            self.reportType = reportType
            self.appealSubmittedBy = appealSubmittedBy
            self.appealActionType = appealActionType
            self.appealActionId = appealActionId
            self.appealLabel = appealLabel
            self.comment = comment
            self.isReporterMuted = isReporterMuted
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsModEventReport {
    public enum ReportType: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case comAtprotoModerationDefsReasonSpam
        case comAtprotoModerationDefsReasonViolation
        case comAtprotoModerationDefsReasonMisleading
        case comAtprotoModerationDefsReasonSexual
        case comAtprotoModerationDefsReasonRude
        case comAtprotoModerationDefsReasonOther
        case comAtprotoModerationDefsReasonAppeal
        case toolsOzoneReportDefsReasonAppeal
        case toolsOzoneReportDefsReasonOther
        case toolsOzoneReportDefsReasonViolenceAnimal
        case toolsOzoneReportDefsReasonViolenceThreats
        case toolsOzoneReportDefsReasonViolenceGraphicContent
        case toolsOzoneReportDefsReasonViolenceGlorification
        case toolsOzoneReportDefsReasonViolenceExtremistContent
        case toolsOzoneReportDefsReasonViolenceTrafficking
        case toolsOzoneReportDefsReasonViolenceOther
        case toolsOzoneReportDefsReasonSexualAbuseContent
        case toolsOzoneReportDefsReasonSexualNCII
        case toolsOzoneReportDefsReasonSexualDeepfake
        case toolsOzoneReportDefsReasonSexualAnimal
        case toolsOzoneReportDefsReasonSexualUnlabeled
        case toolsOzoneReportDefsReasonSexualOther
        case toolsOzoneReportDefsReasonChildSafetyCSAM
        case toolsOzoneReportDefsReasonChildSafetyGroom
        case toolsOzoneReportDefsReasonChildSafetyPrivacy
        case toolsOzoneReportDefsReasonChildSafetyHarassment
        case toolsOzoneReportDefsReasonChildSafetyOther
        case toolsOzoneReportDefsReasonHarassmentTroll
        case toolsOzoneReportDefsReasonHarassmentTargeted
        case toolsOzoneReportDefsReasonHarassmentHateSpeech
        case toolsOzoneReportDefsReasonHarassmentDoxxing
        case toolsOzoneReportDefsReasonHarassmentOther
        case toolsOzoneReportDefsReasonMisleadingBot
        case toolsOzoneReportDefsReasonMisleadingImpersonation
        case toolsOzoneReportDefsReasonMisleadingSpam
        case toolsOzoneReportDefsReasonMisleadingScam
        case toolsOzoneReportDefsReasonMisleadingElections
        case toolsOzoneReportDefsReasonMisleadingOther
        case toolsOzoneReportDefsReasonRuleSiteSecurity
        case toolsOzoneReportDefsReasonRuleProhibitedSales
        case toolsOzoneReportDefsReasonRuleBanEvasion
        case toolsOzoneReportDefsReasonRuleOther
        case toolsOzoneReportDefsReasonSelfHarmContent
        case toolsOzoneReportDefsReasonSelfHarmED
        case toolsOzoneReportDefsReasonSelfHarmStunts
        case toolsOzoneReportDefsReasonSelfHarmSubstances
        case toolsOzoneReportDefsReasonSelfHarmOther
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "com.atproto.moderation.defs#reasonSpam": .comAtprotoModerationDefsReasonSpam
                case "com.atproto.moderation.defs#reasonViolation": .comAtprotoModerationDefsReasonViolation
                case "com.atproto.moderation.defs#reasonMisleading": .comAtprotoModerationDefsReasonMisleading
                case "com.atproto.moderation.defs#reasonSexual": .comAtprotoModerationDefsReasonSexual
                case "com.atproto.moderation.defs#reasonRude": .comAtprotoModerationDefsReasonRude
                case "com.atproto.moderation.defs#reasonOther": .comAtprotoModerationDefsReasonOther
                case "com.atproto.moderation.defs#reasonAppeal": .comAtprotoModerationDefsReasonAppeal
                case "tools.ozone.report.defs#reasonAppeal": .toolsOzoneReportDefsReasonAppeal
                case "tools.ozone.report.defs#reasonOther": .toolsOzoneReportDefsReasonOther
                case "tools.ozone.report.defs#reasonViolenceAnimal": .toolsOzoneReportDefsReasonViolenceAnimal
                case "tools.ozone.report.defs#reasonViolenceThreats": .toolsOzoneReportDefsReasonViolenceThreats
                case "tools.ozone.report.defs#reasonViolenceGraphicContent": .toolsOzoneReportDefsReasonViolenceGraphicContent
                case "tools.ozone.report.defs#reasonViolenceGlorification": .toolsOzoneReportDefsReasonViolenceGlorification
                case "tools.ozone.report.defs#reasonViolenceExtremistContent": .toolsOzoneReportDefsReasonViolenceExtremistContent
                case "tools.ozone.report.defs#reasonViolenceTrafficking": .toolsOzoneReportDefsReasonViolenceTrafficking
                case "tools.ozone.report.defs#reasonViolenceOther": .toolsOzoneReportDefsReasonViolenceOther
                case "tools.ozone.report.defs#reasonSexualAbuseContent": .toolsOzoneReportDefsReasonSexualAbuseContent
                case "tools.ozone.report.defs#reasonSexualNCII": .toolsOzoneReportDefsReasonSexualNCII
                case "tools.ozone.report.defs#reasonSexualDeepfake": .toolsOzoneReportDefsReasonSexualDeepfake
                case "tools.ozone.report.defs#reasonSexualAnimal": .toolsOzoneReportDefsReasonSexualAnimal
                case "tools.ozone.report.defs#reasonSexualUnlabeled": .toolsOzoneReportDefsReasonSexualUnlabeled
                case "tools.ozone.report.defs#reasonSexualOther": .toolsOzoneReportDefsReasonSexualOther
                case "tools.ozone.report.defs#reasonChildSafetyCSAM": .toolsOzoneReportDefsReasonChildSafetyCSAM
                case "tools.ozone.report.defs#reasonChildSafetyGroom": .toolsOzoneReportDefsReasonChildSafetyGroom
                case "tools.ozone.report.defs#reasonChildSafetyPrivacy": .toolsOzoneReportDefsReasonChildSafetyPrivacy
                case "tools.ozone.report.defs#reasonChildSafetyHarassment": .toolsOzoneReportDefsReasonChildSafetyHarassment
                case "tools.ozone.report.defs#reasonChildSafetyOther": .toolsOzoneReportDefsReasonChildSafetyOther
                case "tools.ozone.report.defs#reasonHarassmentTroll": .toolsOzoneReportDefsReasonHarassmentTroll
                case "tools.ozone.report.defs#reasonHarassmentTargeted": .toolsOzoneReportDefsReasonHarassmentTargeted
                case "tools.ozone.report.defs#reasonHarassmentHateSpeech": .toolsOzoneReportDefsReasonHarassmentHateSpeech
                case "tools.ozone.report.defs#reasonHarassmentDoxxing": .toolsOzoneReportDefsReasonHarassmentDoxxing
                case "tools.ozone.report.defs#reasonHarassmentOther": .toolsOzoneReportDefsReasonHarassmentOther
                case "tools.ozone.report.defs#reasonMisleadingBot": .toolsOzoneReportDefsReasonMisleadingBot
                case "tools.ozone.report.defs#reasonMisleadingImpersonation": .toolsOzoneReportDefsReasonMisleadingImpersonation
                case "tools.ozone.report.defs#reasonMisleadingSpam": .toolsOzoneReportDefsReasonMisleadingSpam
                case "tools.ozone.report.defs#reasonMisleadingScam": .toolsOzoneReportDefsReasonMisleadingScam
                case "tools.ozone.report.defs#reasonMisleadingElections": .toolsOzoneReportDefsReasonMisleadingElections
                case "tools.ozone.report.defs#reasonMisleadingOther": .toolsOzoneReportDefsReasonMisleadingOther
                case "tools.ozone.report.defs#reasonRuleSiteSecurity": .toolsOzoneReportDefsReasonRuleSiteSecurity
                case "tools.ozone.report.defs#reasonRuleProhibitedSales": .toolsOzoneReportDefsReasonRuleProhibitedSales
                case "tools.ozone.report.defs#reasonRuleBanEvasion": .toolsOzoneReportDefsReasonRuleBanEvasion
                case "tools.ozone.report.defs#reasonRuleOther": .toolsOzoneReportDefsReasonRuleOther
                case "tools.ozone.report.defs#reasonSelfHarmContent": .toolsOzoneReportDefsReasonSelfHarmContent
                case "tools.ozone.report.defs#reasonSelfHarmED": .toolsOzoneReportDefsReasonSelfHarmED
                case "tools.ozone.report.defs#reasonSelfHarmStunts": .toolsOzoneReportDefsReasonSelfHarmStunts
                case "tools.ozone.report.defs#reasonSelfHarmSubstances": .toolsOzoneReportDefsReasonSelfHarmSubstances
                case "tools.ozone.report.defs#reasonSelfHarmOther": .toolsOzoneReportDefsReasonSelfHarmOther
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .comAtprotoModerationDefsReasonSpam: "com.atproto.moderation.defs#reasonSpam"
            case .comAtprotoModerationDefsReasonViolation: "com.atproto.moderation.defs#reasonViolation"
            case .comAtprotoModerationDefsReasonMisleading: "com.atproto.moderation.defs#reasonMisleading"
            case .comAtprotoModerationDefsReasonSexual: "com.atproto.moderation.defs#reasonSexual"
            case .comAtprotoModerationDefsReasonRude: "com.atproto.moderation.defs#reasonRude"
            case .comAtprotoModerationDefsReasonOther: "com.atproto.moderation.defs#reasonOther"
            case .comAtprotoModerationDefsReasonAppeal: "com.atproto.moderation.defs#reasonAppeal"
            case .toolsOzoneReportDefsReasonAppeal: "tools.ozone.report.defs#reasonAppeal"
            case .toolsOzoneReportDefsReasonOther: "tools.ozone.report.defs#reasonOther"
            case .toolsOzoneReportDefsReasonViolenceAnimal: "tools.ozone.report.defs#reasonViolenceAnimal"
            case .toolsOzoneReportDefsReasonViolenceThreats: "tools.ozone.report.defs#reasonViolenceThreats"
            case .toolsOzoneReportDefsReasonViolenceGraphicContent: "tools.ozone.report.defs#reasonViolenceGraphicContent"
            case .toolsOzoneReportDefsReasonViolenceGlorification: "tools.ozone.report.defs#reasonViolenceGlorification"
            case .toolsOzoneReportDefsReasonViolenceExtremistContent: "tools.ozone.report.defs#reasonViolenceExtremistContent"
            case .toolsOzoneReportDefsReasonViolenceTrafficking: "tools.ozone.report.defs#reasonViolenceTrafficking"
            case .toolsOzoneReportDefsReasonViolenceOther: "tools.ozone.report.defs#reasonViolenceOther"
            case .toolsOzoneReportDefsReasonSexualAbuseContent: "tools.ozone.report.defs#reasonSexualAbuseContent"
            case .toolsOzoneReportDefsReasonSexualNCII: "tools.ozone.report.defs#reasonSexualNCII"
            case .toolsOzoneReportDefsReasonSexualDeepfake: "tools.ozone.report.defs#reasonSexualDeepfake"
            case .toolsOzoneReportDefsReasonSexualAnimal: "tools.ozone.report.defs#reasonSexualAnimal"
            case .toolsOzoneReportDefsReasonSexualUnlabeled: "tools.ozone.report.defs#reasonSexualUnlabeled"
            case .toolsOzoneReportDefsReasonSexualOther: "tools.ozone.report.defs#reasonSexualOther"
            case .toolsOzoneReportDefsReasonChildSafetyCSAM: "tools.ozone.report.defs#reasonChildSafetyCSAM"
            case .toolsOzoneReportDefsReasonChildSafetyGroom: "tools.ozone.report.defs#reasonChildSafetyGroom"
            case .toolsOzoneReportDefsReasonChildSafetyPrivacy: "tools.ozone.report.defs#reasonChildSafetyPrivacy"
            case .toolsOzoneReportDefsReasonChildSafetyHarassment: "tools.ozone.report.defs#reasonChildSafetyHarassment"
            case .toolsOzoneReportDefsReasonChildSafetyOther: "tools.ozone.report.defs#reasonChildSafetyOther"
            case .toolsOzoneReportDefsReasonHarassmentTroll: "tools.ozone.report.defs#reasonHarassmentTroll"
            case .toolsOzoneReportDefsReasonHarassmentTargeted: "tools.ozone.report.defs#reasonHarassmentTargeted"
            case .toolsOzoneReportDefsReasonHarassmentHateSpeech: "tools.ozone.report.defs#reasonHarassmentHateSpeech"
            case .toolsOzoneReportDefsReasonHarassmentDoxxing: "tools.ozone.report.defs#reasonHarassmentDoxxing"
            case .toolsOzoneReportDefsReasonHarassmentOther: "tools.ozone.report.defs#reasonHarassmentOther"
            case .toolsOzoneReportDefsReasonMisleadingBot: "tools.ozone.report.defs#reasonMisleadingBot"
            case .toolsOzoneReportDefsReasonMisleadingImpersonation: "tools.ozone.report.defs#reasonMisleadingImpersonation"
            case .toolsOzoneReportDefsReasonMisleadingSpam: "tools.ozone.report.defs#reasonMisleadingSpam"
            case .toolsOzoneReportDefsReasonMisleadingScam: "tools.ozone.report.defs#reasonMisleadingScam"
            case .toolsOzoneReportDefsReasonMisleadingElections: "tools.ozone.report.defs#reasonMisleadingElections"
            case .toolsOzoneReportDefsReasonMisleadingOther: "tools.ozone.report.defs#reasonMisleadingOther"
            case .toolsOzoneReportDefsReasonRuleSiteSecurity: "tools.ozone.report.defs#reasonRuleSiteSecurity"
            case .toolsOzoneReportDefsReasonRuleProhibitedSales: "tools.ozone.report.defs#reasonRuleProhibitedSales"
            case .toolsOzoneReportDefsReasonRuleBanEvasion: "tools.ozone.report.defs#reasonRuleBanEvasion"
            case .toolsOzoneReportDefsReasonRuleOther: "tools.ozone.report.defs#reasonRuleOther"
            case .toolsOzoneReportDefsReasonSelfHarmContent: "tools.ozone.report.defs#reasonSelfHarmContent"
            case .toolsOzoneReportDefsReasonSelfHarmED: "tools.ozone.report.defs#reasonSelfHarmED"
            case .toolsOzoneReportDefsReasonSelfHarmStunts: "tools.ozone.report.defs#reasonSelfHarmStunts"
            case .toolsOzoneReportDefsReasonSelfHarmSubstances: "tools.ozone.report.defs#reasonSelfHarmSubstances"
            case .toolsOzoneReportDefsReasonSelfHarmOther: "tools.ozone.report.defs#reasonSelfHarmOther"
            case .other(let value): value
            }
        }
    }
}
