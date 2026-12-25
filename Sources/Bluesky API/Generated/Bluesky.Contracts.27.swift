import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Bluesky.API.Com.Atproto {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Moderation: Moderation.Interface, Sendable {
        public protocol Interface {
            func createReport(_ request: Bluesky.API.Com.Atproto.Moderation.Request.CreateReport) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Moderation.Reply.CreateReport
        }
    }
}

extension Bluesky.API.Com.Atproto.Moderation: HTTP.Interface {}

extension Bluesky.API.Com.Atproto.Moderation.CreateReport: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.moderation.createReport"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Moderation.Request.CreateReport.self)
    }
}

extension Bluesky.API.Com.Atproto.Moderation {
    public enum Request {}
}

extension Bluesky.API.Com.Atproto.Moderation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateReport: Hashable, Sendable, JSON.Coded {
        @Named("reasonType")
        public var reasonType: Bluesky.API.Com.Atproto.Moderation.Request.CreateReport.ReasonType
        public var subject: Bluesky.API.Com.Atproto.Moderation.Request.CreateReport.Subject
        public var reason: String?
        @Named("modTool")
        public var modTool: Bluesky.ComAtprotoModerationCreateReportModTool?

        public init(
            reasonType: Bluesky.API.Com.Atproto.Moderation.Request.CreateReport.ReasonType,
            subject: Bluesky.API.Com.Atproto.Moderation.Request.CreateReport.Subject,
            reason: String? = nil,
            modTool: Bluesky.ComAtprotoModerationCreateReportModTool? = nil
        ) {
            self.reasonType = reasonType
            self.subject = subject
            self.reason = reason
            self.modTool = modTool
        }
    }
}

extension Bluesky.API.Com.Atproto.Moderation {
    public enum Reply {}
}

extension Bluesky.API.Com.Atproto.Moderation.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateReport: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        @Named("reasonType")
        public var reasonType: Bluesky.API.Com.Atproto.Moderation.Reply.CreateReport.ReasonType
        public var subject: Bluesky.API.Com.Atproto.Moderation.Reply.CreateReport.Subject
        @Named("reportedBy")
        public var reportedBy: String
        @Named("createdAt")
        public var createdAt: String
        public var reason: String?

        public init(
            id: Int64,
            reasonType: Bluesky.API.Com.Atproto.Moderation.Reply.CreateReport.ReasonType,
            subject: Bluesky.API.Com.Atproto.Moderation.Reply.CreateReport.Subject,
            reportedBy: String,
            createdAt: String,
            reason: String? = nil
        ) {
            self.id = id
            self.reasonType = reasonType
            self.subject = subject
            self.reportedBy = reportedBy
            self.createdAt = createdAt
            self.reason = reason
        }
    }
}

extension Bluesky.API.Com.Atproto.Moderation.Request.CreateReport {
    public enum ReasonType: Hashable, Sendable, JSON.Coded, RawRepresentable {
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

extension Bluesky.API.Com.Atproto.Moderation.Request.CreateReport {
    public enum Subject: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoAdminDefsRepoRef(Bluesky.ComAtprotoAdminDefsRepoRef)
        indirect case comAtprotoRepoStrongRefMember(Bluesky.ComAtprotoRepoStrongRefMember)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("com.atproto.repo.strongRef") {
                        return .comAtprotoRepoStrongRefMember(try Bluesky.ComAtprotoRepoStrongRefMember.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("com.atproto.admin.defs#repoRef") {
                        return .comAtprotoAdminDefsRepoRef(try Bluesky.ComAtprotoAdminDefsRepoRef.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .comAtprotoAdminDefsRepoRef(let value): try Bluesky.ComAtprotoAdminDefsRepoRef.coder.json(value)
                    case .comAtprotoRepoStrongRefMember(let value): try Bluesky.ComAtprotoRepoStrongRefMember.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Bluesky.API.Com.Atproto.Moderation.Reply.CreateReport {
    public enum ReasonType: Hashable, Sendable, JSON.Coded, RawRepresentable {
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

extension Bluesky.API.Com.Atproto.Moderation.Reply.CreateReport {
    public enum Subject: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoAdminDefsRepoRef(Bluesky.ComAtprotoAdminDefsRepoRef)
        indirect case comAtprotoRepoStrongRefMember(Bluesky.ComAtprotoRepoStrongRefMember)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("com.atproto.repo.strongRef") {
                        return .comAtprotoRepoStrongRefMember(try Bluesky.ComAtprotoRepoStrongRefMember.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("com.atproto.admin.defs#repoRef") {
                        return .comAtprotoAdminDefsRepoRef(try Bluesky.ComAtprotoAdminDefsRepoRef.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .comAtprotoAdminDefsRepoRef(let value): try Bluesky.ComAtprotoAdminDefsRepoRef.coder.json(value)
                    case .comAtprotoRepoStrongRefMember(let value): try Bluesky.ComAtprotoRepoStrongRefMember.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
