import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsSubjectStatusView: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var subject: Bluesky.ToolsOzoneModerationDefsSubjectStatusView.Subject
        @Named("updatedAt")
        public var updatedAt: String
        @Named("createdAt")
        public var createdAt: String
        @Named("reviewState")
        public var reviewState: Bluesky.ToolsOzoneModerationDefsSubjectStatusView.ReviewState
        public var hosting: Bluesky.ToolsOzoneModerationDefsSubjectStatusView.Hosting?
        @Named("subjectBlobCids")
        public var subjectBlobCids: [String]?
        @Named("subjectRepoHandle")
        public var subjectRepoHandle: String?
        public var comment: String?
        @Named("priorityScore")
        public var priorityScore: Int64?
        @Named("muteUntil")
        public var muteUntil: String?
        @Named("muteReportingUntil")
        public var muteReportingUntil: String?
        @Named("lastReviewedBy")
        public var lastReviewedBy: String?
        @Named("lastReviewedAt")
        public var lastReviewedAt: String?
        @Named("lastReportedAt")
        public var lastReportedAt: String?
        @Named("lastAppealedAt")
        public var lastAppealedAt: String?
        public var takendown: Bool?
        public var appealed: Bool?
        @Named("suspendUntil")
        public var suspendUntil: String?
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
            updatedAt: String,
            createdAt: String,
            reviewState: Bluesky.ToolsOzoneModerationDefsSubjectStatusView.ReviewState,
            hosting: Bluesky.ToolsOzoneModerationDefsSubjectStatusView.Hosting? = nil,
            subjectBlobCids: [String]? = nil,
            subjectRepoHandle: String? = nil,
            comment: String? = nil,
            priorityScore: Int64? = nil,
            muteUntil: String? = nil,
            muteReportingUntil: String? = nil,
            lastReviewedBy: String? = nil,
            lastReviewedAt: String? = nil,
            lastReportedAt: String? = nil,
            lastAppealedAt: String? = nil,
            takendown: Bool? = nil,
            appealed: Bool? = nil,
            suspendUntil: String? = nil,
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

extension Bluesky.ToolsOzoneModerationDefsSubjectStatusView {
    public enum Subject: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoAdminDefsRepoRef(Bluesky.ComAtprotoAdminDefsRepoRef)
        indirect case comAtprotoRepoStrongRefMember(Bluesky.ComAtprotoRepoStrongRefMember)
        indirect case chatBskyConvoDefsMessageRef(Bluesky.ChatBskyConvoDefsMessageRef)
        indirect case chatBskyConvoDefsConvoRef(Bluesky.ChatBskyConvoDefsConvoRef)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#messageRef") {
                        return .chatBskyConvoDefsMessageRef(try Bluesky.ChatBskyConvoDefsMessageRef.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("com.atproto.repo.strongRef") {
                        return .comAtprotoRepoStrongRefMember(try Bluesky.ComAtprotoRepoStrongRefMember.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#convoRef") { return .chatBskyConvoDefsConvoRef(try Bluesky.ChatBskyConvoDefsConvoRef.coder.parse(json: json)) }
                    if json.isObject && json["$type"] == .string("com.atproto.admin.defs#repoRef") {
                        return .comAtprotoAdminDefsRepoRef(try Bluesky.ComAtprotoAdminDefsRepoRef.coder.parse(json: json))
                    }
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
}

extension Bluesky.ToolsOzoneModerationDefsSubjectStatusView {
    public enum Hosting: Hashable, Sendable, JSON.Coded {
        indirect case toolsOzoneModerationDefsAccountHosting(Bluesky.ToolsOzoneModerationDefsAccountHosting)
        indirect case toolsOzoneModerationDefsRecordHosting(Bluesky.ToolsOzoneModerationDefsRecordHosting)
        case other(JSON)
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
}

extension Bluesky.ToolsOzoneModerationDefsSubjectStatusView {
    public enum ReviewState: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case toolsOzoneModerationDefsReviewOpen
        case toolsOzoneModerationDefsReviewEscalated
        case toolsOzoneModerationDefsReviewClosed
        case toolsOzoneModerationDefsReviewNone
        case other(String)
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
        public var rawValue: String {
            switch self {
            case .toolsOzoneModerationDefsReviewOpen: "tools.ozone.moderation.defs#reviewOpen"
            case .toolsOzoneModerationDefsReviewEscalated: "tools.ozone.moderation.defs#reviewEscalated"
            case .toolsOzoneModerationDefsReviewClosed: "tools.ozone.moderation.defs#reviewClosed"
            case .toolsOzoneModerationDefsReviewNone: "tools.ozone.moderation.defs#reviewNone"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsSubjectStatusView {
    public enum AgeAssuranceState: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case pending
        case assured
        case unknown
        case reset
        case blocked
        case other(String)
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
        public var rawValue: String {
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
}

extension Bluesky.ToolsOzoneModerationDefsSubjectStatusView {
    public enum AgeAssuranceUpdatedBy: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case admin
        case user
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "admin": .admin
                case "user": .user
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .admin: "admin"
            case .user: "user"
            case .other(let value): value
            }
        }
    }
}
