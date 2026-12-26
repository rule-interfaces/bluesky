public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneReportDefsReportView: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        @Named("eventId")
        public var eventId: Int64
        public var status: Bluesky.ToolsOzoneReportDefsReportView.Status
        public var subject: Bluesky.ToolsOzoneModerationDefsSubjectView
        @Named("reportType")
        public var reportType: Bluesky.ToolsOzoneReportDefsReportView.ReportType
        @Named("reportedBy")
        public var reportedBy: Coder::Coder.Text<W3C.DID>
        public var reporter: Bluesky.ToolsOzoneModerationDefsSubjectView
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("priorityLevel")
        public var priorityLevel: String?
        @Named("priorityScore")
        public var priorityScore: Int64?
        @Named("priorityTargetMinutes")
        public var priorityTargetMinutes: Int64?
        @Named("resolutionTimeSec")
        public var resolutionTimeSec: Int64?
        @Named("priorityTargetMet")
        public var priorityTargetMet: Bool?
        public var comment: String?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("queuedAt")
        public var queuedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("actionEventIds")
        public var actionEventIds: [Int64]?
        public var actions: [Bluesky.ToolsOzoneModerationDefsModEventView]?
        @Named("actionNote")
        public var actionNote: String?
        @Named("subjectStatus")
        public var subjectStatus: Bluesky.ToolsOzoneModerationDefsSubjectStatusView?
        @Named("relatedReportCount")
        public var relatedReportCount: Int64?
        public var assignment: Bluesky.ToolsOzoneReportDefsReportAssignment?
        public var queue: Bluesky.ToolsOzoneQueueDefsQueueView?
        @Named("isMuted")
        public var isMuted: Bool?
        @Named("isAutomated")
        public var isAutomated: Bool?

        public init(
            id: Int64,
            eventId: Int64,
            status: Bluesky.ToolsOzoneReportDefsReportView.Status,
            subject: Bluesky.ToolsOzoneModerationDefsSubjectView,
            reportType: Bluesky.ToolsOzoneReportDefsReportView.ReportType,
            reportedBy: Coder::Coder.Text<W3C.DID>,
            reporter: Bluesky.ToolsOzoneModerationDefsSubjectView,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            priorityLevel: String? = nil,
            priorityScore: Int64? = nil,
            priorityTargetMinutes: Int64? = nil,
            resolutionTimeSec: Int64? = nil,
            priorityTargetMet: Bool? = nil,
            comment: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            queuedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            actionEventIds: [Int64]? = nil,
            actions: [Bluesky.ToolsOzoneModerationDefsModEventView]? = nil,
            actionNote: String? = nil,
            subjectStatus: Bluesky.ToolsOzoneModerationDefsSubjectStatusView? = nil,
            relatedReportCount: Int64? = nil,
            assignment: Bluesky.ToolsOzoneReportDefsReportAssignment? = nil,
            queue: Bluesky.ToolsOzoneQueueDefsQueueView? = nil,
            isMuted: Bool? = nil,
            isAutomated: Bool? = nil
        ) {
            self.id = id
            self.eventId = eventId
            self.status = status
            self.subject = subject
            self.reportType = reportType
            self.reportedBy = reportedBy
            self.reporter = reporter
            self.createdAt = createdAt
            self.priorityLevel = priorityLevel
            self.priorityScore = priorityScore
            self.priorityTargetMinutes = priorityTargetMinutes
            self.resolutionTimeSec = resolutionTimeSec
            self.priorityTargetMet = priorityTargetMet
            self.comment = comment
            self.updatedAt = updatedAt
            self.queuedAt = queuedAt
            self.actionEventIds = actionEventIds
            self.actions = actions
            self.actionNote = actionNote
            self.subjectStatus = subjectStatus
            self.relatedReportCount = relatedReportCount
            self.assignment = assignment
            self.queue = queue
            self.isMuted = isMuted
            self.isAutomated = isAutomated
        }
    }
}

extension Bluesky.ToolsOzoneReportDefsReportView.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "closed": .closed
            case "escalated": .escalated
            case "queued": .queued
            case "assigned": .assigned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .closed: "closed"
        case .escalated: "escalated"
        case .queued: "queued"
        case .assigned: "assigned"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneReportDefsReportView.ReportType {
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
            case "tools.ozone.report.defs#reasonSexualNCII": .toolsOzoneReportDefsReasonSexualNcii
            case "tools.ozone.report.defs#reasonSexualDeepfake": .toolsOzoneReportDefsReasonSexualDeepfake
            case "tools.ozone.report.defs#reasonSexualAnimal": .toolsOzoneReportDefsReasonSexualAnimal
            case "tools.ozone.report.defs#reasonSexualUnlabeled": .toolsOzoneReportDefsReasonSexualUnlabeled
            case "tools.ozone.report.defs#reasonSexualOther": .toolsOzoneReportDefsReasonSexualOther
            case "tools.ozone.report.defs#reasonChildSafetyCSAM": .toolsOzoneReportDefsReasonChildSafetyCsam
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
            case "tools.ozone.report.defs#reasonSelfHarmED": .toolsOzoneReportDefsReasonSelfHarmEd
            case "tools.ozone.report.defs#reasonSelfHarmStunts": .toolsOzoneReportDefsReasonSelfHarmStunts
            case "tools.ozone.report.defs#reasonSelfHarmSubstances": .toolsOzoneReportDefsReasonSelfHarmSubstances
            case "tools.ozone.report.defs#reasonSelfHarmOther": .toolsOzoneReportDefsReasonSelfHarmOther
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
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
        case .toolsOzoneReportDefsReasonSexualNcii: "tools.ozone.report.defs#reasonSexualNCII"
        case .toolsOzoneReportDefsReasonSexualDeepfake: "tools.ozone.report.defs#reasonSexualDeepfake"
        case .toolsOzoneReportDefsReasonSexualAnimal: "tools.ozone.report.defs#reasonSexualAnimal"
        case .toolsOzoneReportDefsReasonSexualUnlabeled: "tools.ozone.report.defs#reasonSexualUnlabeled"
        case .toolsOzoneReportDefsReasonSexualOther: "tools.ozone.report.defs#reasonSexualOther"
        case .toolsOzoneReportDefsReasonChildSafetyCsam: "tools.ozone.report.defs#reasonChildSafetyCSAM"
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
        case .toolsOzoneReportDefsReasonSelfHarmEd: "tools.ozone.report.defs#reasonSelfHarmED"
        case .toolsOzoneReportDefsReasonSelfHarmStunts: "tools.ozone.report.defs#reasonSelfHarmStunts"
        case .toolsOzoneReportDefsReasonSelfHarmSubstances: "tools.ozone.report.defs#reasonSelfHarmSubstances"
        case .toolsOzoneReportDefsReasonSelfHarmOther: "tools.ozone.report.defs#reasonSelfHarmOther"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneReportDefsReportView {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case escalated
        case queued
        case assigned
        case other(String)
    }
}

extension Bluesky.ToolsOzoneReportDefsReportView {
    public enum ReportType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
        case toolsOzoneReportDefsReasonSexualNcii
        case toolsOzoneReportDefsReasonSexualDeepfake
        case toolsOzoneReportDefsReasonSexualAnimal
        case toolsOzoneReportDefsReasonSexualUnlabeled
        case toolsOzoneReportDefsReasonSexualOther
        case toolsOzoneReportDefsReasonChildSafetyCsam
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
        case toolsOzoneReportDefsReasonSelfHarmEd
        case toolsOzoneReportDefsReasonSelfHarmStunts
        case toolsOzoneReportDefsReasonSelfHarmSubstances
        case toolsOzoneReportDefsReasonSelfHarmOther
        case other(String)
    }
}
