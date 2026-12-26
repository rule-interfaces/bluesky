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
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsSubjectStatusView: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var subject: Bluesky.ToolsOzoneModerationDefsSubjectStatusView.Subject
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("reviewState")
        public var reviewState: Bluesky.ToolsOzoneModerationDefsSubjectStatusView.ReviewState
        public var hosting: Bluesky.ToolsOzoneModerationDefsSubjectStatusView.Hosting?
        @Named("subjectBlobCids")
        public var subjectBlobCids: [Coder::Coder.Text<Bluesky.ATProtocol.CID>]?
        @Named("subjectRepoHandle")
        public var subjectRepoHandle: String?
        public var comment: String?
        @Named("priorityScore")
        public var priorityScore: Int64?
        @Named("muteUntil")
        public var muteUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("muteReportingUntil")
        public var muteReportingUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastReviewedBy")
        public var lastReviewedBy: Coder::Coder.Text<W3C.DID>?
        @Named("lastReviewedAt")
        public var lastReviewedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastReportedAt")
        public var lastReportedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastAppealedAt")
        public var lastAppealedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var takendown: Bool?
        public var appealed: Bool?
        @Named("suspendUntil")
        public var suspendUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tags: [String]?
        @Named("accountStrike")
        public var accountStrike: Bluesky.ToolsOzoneModerationDefsAccountStrike?
        @Named("ageAssuranceState")
        public var ageAssuranceState: Bluesky.ToolsOzoneModerationDefsSubjectStatusView.AgeAssuranceState?
        @Named("ageAssuranceUpdatedBy")
        public var ageAssuranceUpdatedBy: Bluesky.ToolsOzoneModerationDefsSubjectStatusView.AgeAssuranceUpdatedBy?

        public init(
            id: Int64,
            subject: Bluesky.ToolsOzoneModerationDefsSubjectStatusView.Subject,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            reviewState: Bluesky.ToolsOzoneModerationDefsSubjectStatusView.ReviewState,
            hosting: Bluesky.ToolsOzoneModerationDefsSubjectStatusView.Hosting? = nil,
            subjectBlobCids: [Coder::Coder.Text<Bluesky.ATProtocol.CID>]? = nil,
            subjectRepoHandle: String? = nil,
            comment: String? = nil,
            priorityScore: Int64? = nil,
            muteUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            muteReportingUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastReviewedBy: Coder::Coder.Text<W3C.DID>? = nil,
            lastReviewedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastReportedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastAppealedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            takendown: Bool? = nil,
            appealed: Bool? = nil,
            suspendUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tags: [String]? = nil,
            accountStrike: Bluesky.ToolsOzoneModerationDefsAccountStrike? = nil,
            ageAssuranceState: Bluesky.ToolsOzoneModerationDefsSubjectStatusView.AgeAssuranceState? = nil,
            ageAssuranceUpdatedBy: Bluesky.ToolsOzoneModerationDefsSubjectStatusView.AgeAssuranceUpdatedBy? = nil
        ) {
            self.id = id
            self.subject = subject
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.reviewState = reviewState
            self.hosting = hosting
            self.subjectBlobCids = subjectBlobCids
            self.subjectRepoHandle = subjectRepoHandle
            self.comment = comment
            self.priorityScore = priorityScore
            self.muteUntil = muteUntil
            self.muteReportingUntil = muteReportingUntil
            self.lastReviewedBy = lastReviewedBy
            self.lastReviewedAt = lastReviewedAt
            self.lastReportedAt = lastReportedAt
            self.lastAppealedAt = lastAppealedAt
            self.takendown = takendown
            self.appealed = appealed
            self.suspendUntil = suspendUntil
            self.tags = tags
            self.accountStrike = accountStrike
            self.ageAssuranceState = ageAssuranceState
            self.ageAssuranceUpdatedBy = ageAssuranceUpdatedBy
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsSubjectStatusView.Subject {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#messageRef") {
                    return .chatBskyConvoDefsMessageRef(try Bluesky.ChatBskyConvoDefsMessageRef.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("com.atproto.repo.strongRef") { return .comAtprotoRepoStrongRefMember(try Bluesky.ComAtprotoRepoStrongRefMember.coder.parse(json: json)) }
                if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#convoRef") { return .chatBskyConvoDefsConvoRef(try Bluesky.ChatBskyConvoDefsConvoRef.coder.parse(json: json)) }
                if json.isObject && json["$type"] == .string("com.atproto.admin.defs#repoRef") { return .comAtprotoAdminDefsRepoRef(try Bluesky.ComAtprotoAdminDefsRepoRef.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .comAtprotoAdminDefsRepoRef(let value): try Bluesky.ComAtprotoAdminDefsRepoRef.coder.json(value)
                case .comAtprotoRepoStrongRefMember(let value): try Bluesky.ComAtprotoRepoStrongRefMember.coder.json(value)
                case .chatBskyConvoDefsMessageRef(let value): try Bluesky.ChatBskyConvoDefsMessageRef.coder.json(value)
                case .chatBskyConvoDefsConvoRef(let value): try Bluesky.ChatBskyConvoDefsConvoRef.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Bluesky.ToolsOzoneModerationDefsSubjectStatusView.Hosting {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#accountHosting") {
                    return .toolsOzoneModerationDefsAccountHosting(try Bluesky.ToolsOzoneModerationDefsAccountHosting.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#recordHosting") {
                    return .toolsOzoneModerationDefsRecordHosting(try Bluesky.ToolsOzoneModerationDefsRecordHosting.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .toolsOzoneModerationDefsAccountHosting(let value): try Bluesky.ToolsOzoneModerationDefsAccountHosting.coder.json(value)
                case .toolsOzoneModerationDefsRecordHosting(let value): try Bluesky.ToolsOzoneModerationDefsRecordHosting.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Bluesky.ToolsOzoneModerationDefsSubjectStatusView.ReviewState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tools.ozone.moderation.defs#reviewOpen": .toolsOzoneModerationDefsReviewOpen
            case "tools.ozone.moderation.defs#reviewEscalated": .toolsOzoneModerationDefsReviewEscalated
            case "tools.ozone.moderation.defs#reviewClosed": .toolsOzoneModerationDefsReviewClosed
            case "tools.ozone.moderation.defs#reviewNone": .toolsOzoneModerationDefsReviewNone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .toolsOzoneModerationDefsReviewOpen: "tools.ozone.moderation.defs#reviewOpen"
        case .toolsOzoneModerationDefsReviewEscalated: "tools.ozone.moderation.defs#reviewEscalated"
        case .toolsOzoneModerationDefsReviewClosed: "tools.ozone.moderation.defs#reviewClosed"
        case .toolsOzoneModerationDefsReviewNone: "tools.ozone.moderation.defs#reviewNone"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsSubjectStatusView.AgeAssuranceState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "assured": .assured
            case "unknown": .unknown
            case "reset": .reset
            case "blocked": .blocked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .assured: "assured"
        case .unknown: "unknown"
        case .reset: "reset"
        case .blocked: "blocked"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsSubjectStatusView.AgeAssuranceUpdatedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "admin"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsSubjectStatusView {
    public enum Subject: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoAdminDefsRepoRef(Bluesky.ComAtprotoAdminDefsRepoRef)
        indirect case comAtprotoRepoStrongRefMember(Bluesky.ComAtprotoRepoStrongRefMember)
        indirect case chatBskyConvoDefsMessageRef(Bluesky.ChatBskyConvoDefsMessageRef)
        indirect case chatBskyConvoDefsConvoRef(Bluesky.ChatBskyConvoDefsConvoRef)
        case other(JSON)
    }
}

extension Bluesky.ToolsOzoneModerationDefsSubjectStatusView {
    public enum Hosting: Hashable, Sendable, JSON.Coded {
        indirect case toolsOzoneModerationDefsAccountHosting(Bluesky.ToolsOzoneModerationDefsAccountHosting)
        indirect case toolsOzoneModerationDefsRecordHosting(Bluesky.ToolsOzoneModerationDefsRecordHosting)
        case other(JSON)
    }
}

extension Bluesky.ToolsOzoneModerationDefsSubjectStatusView {
    public enum ReviewState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case toolsOzoneModerationDefsReviewOpen
        case toolsOzoneModerationDefsReviewEscalated
        case toolsOzoneModerationDefsReviewClosed
        case toolsOzoneModerationDefsReviewNone
        case other(String)
    }
}

extension Bluesky.ToolsOzoneModerationDefsSubjectStatusView {
    public enum AgeAssuranceState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case assured
        case unknown
        case reset
        case blocked
        case other(String)
    }
}

extension Bluesky.ToolsOzoneModerationDefsSubjectStatusView {
    public enum AgeAssuranceUpdatedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case user
        case other(String)
    }
}
