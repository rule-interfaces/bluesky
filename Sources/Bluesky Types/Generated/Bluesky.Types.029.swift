public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyLabelerDefsLabelerViewDetailed: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyLabelerDefsLabelerViewDetailed.TypeValue
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        public var creator: Bluesky.AppBskyActorDefsProfileView
        public var policies: Bluesky.AppBskyLabelerDefsLabelerPolicies
        @Named("indexedAt")
        public var indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("likeCount")
        public var likeCount: Int64?
        public var viewer: Bluesky.AppBskyLabelerDefsLabelerViewerState?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        @Named("reasonTypes")
        public var reasonTypes: [Bluesky.AppBskyLabelerDefsLabelerViewDetailed.ReasonTypes]?
        @Named("subjectTypes")
        public var subjectTypes: [Bluesky.AppBskyLabelerDefsLabelerViewDetailed.SubjectTypes]?
        @Named("subjectCollections")
        public var subjectCollections: [Coder::Coder.Text<Bluesky.ATProtocol.NSID>]?

        public init(
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            creator: Bluesky.AppBskyActorDefsProfileView,
            policies: Bluesky.AppBskyLabelerDefsLabelerPolicies,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            likeCount: Int64? = nil,
            viewer: Bluesky.AppBskyLabelerDefsLabelerViewerState? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            reasonTypes: [Bluesky.AppBskyLabelerDefsLabelerViewDetailed.ReasonTypes]? = nil,
            subjectTypes: [Bluesky.AppBskyLabelerDefsLabelerViewDetailed.SubjectTypes]? = nil,
            subjectCollections: [Coder::Coder.Text<Bluesky.ATProtocol.NSID>]? = nil
        ) {
            self.uri = uri
            self.cid = cid
            self.creator = creator
            self.policies = policies
            self.indexedAt = indexedAt
            self.likeCount = likeCount
            self.viewer = viewer
            self.labels = labels
            self.reasonTypes = reasonTypes
            self.subjectTypes = subjectTypes
            self.subjectCollections = subjectCollections
            self.type = .appBskyLabelerDefsLabelerViewDetailed
        }

        private init(
            type: Bluesky.AppBskyLabelerDefsLabelerViewDetailed.TypeValue,
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            creator: Bluesky.AppBskyActorDefsProfileView,
            policies: Bluesky.AppBskyLabelerDefsLabelerPolicies,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            likeCount: Int64?,
            viewer: Bluesky.AppBskyLabelerDefsLabelerViewerState?,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]?,
            reasonTypes: [Bluesky.AppBskyLabelerDefsLabelerViewDetailed.ReasonTypes]?,
            subjectTypes: [Bluesky.AppBskyLabelerDefsLabelerViewDetailed.SubjectTypes]?,
            subjectCollections: [Coder::Coder.Text<Bluesky.ATProtocol.NSID>]?
        ) {
            self.type = type
            self.uri = uri
            self.cid = cid
            self.creator = creator
            self.policies = policies
            self.indexedAt = indexedAt
            self.likeCount = likeCount
            self.viewer = viewer
            self.labels = labels
            self.reasonTypes = reasonTypes
            self.subjectTypes = subjectTypes
            self.subjectCollections = subjectCollections
        }
    }
}

extension Bluesky.AppBskyLabelerDefsLabelerViewDetailed.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyLabelerDefsLabelerViewDetailed.ReasonTypes {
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

extension Bluesky.AppBskyLabelerDefsLabelerViewDetailed.SubjectTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "record": .record
            case "chat": .chat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .record: "record"
        case .chat: "chat"
        case .other(let value): value
        }
    }
}

extension Bluesky.AppBskyLabelerDefsLabelerViewDetailed {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyLabelerDefsLabelerViewDetailed = "app.bsky.labeler.defs#labelerViewDetailed"
    }
}

extension Bluesky.AppBskyLabelerDefsLabelerViewDetailed {
    public enum ReasonTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Bluesky.AppBskyLabelerDefsLabelerViewDetailed {
    public enum SubjectTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case record
        case chat
        case other(String)
    }
}
