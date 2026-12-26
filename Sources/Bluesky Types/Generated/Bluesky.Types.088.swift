public import Bluesky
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
    public struct ToolsOzoneInboxDefsSubjectViewDetail: Hashable, Sendable, JSON.Coded {
        public var src: Coder::Coder.Text<W3C.DID>
        @Named("isRead")
        public var isRead: Bool
        public var subject: Bluesky.ToolsOzoneInboxDefsSubjectViewDetail.Subject
        public var enforcement: Bluesky.ToolsOzoneInboxDefsEnforcementView
        public var actions: [Bluesky.ToolsOzoneInboxDefsActionView]
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var record: JSON?
        public var account: Bluesky.ToolsOzoneInboxDefsAccountPreview?
        public var appeal: Bluesky.ToolsOzoneInboxDefsAppealView?
        @Named("availableActions")
        public var availableActions: [String]?
        public var cursor: String?
        public var reports: Bluesky.ToolsOzoneInboxDefsReportsSummary?

        public init(
            src: Coder::Coder.Text<W3C.DID>,
            isRead: Bool,
            subject: Bluesky.ToolsOzoneInboxDefsSubjectViewDetail.Subject,
            enforcement: Bluesky.ToolsOzoneInboxDefsEnforcementView,
            actions: [Bluesky.ToolsOzoneInboxDefsActionView],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            record: JSON? = nil,
            account: Bluesky.ToolsOzoneInboxDefsAccountPreview? = nil,
            appeal: Bluesky.ToolsOzoneInboxDefsAppealView? = nil,
            availableActions: [String]? = nil,
            cursor: String? = nil,
            reports: Bluesky.ToolsOzoneInboxDefsReportsSummary? = nil
        ) {
            self.src = src
            self.isRead = isRead
            self.subject = subject
            self.enforcement = enforcement
            self.actions = actions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.record = record
            self.account = account
            self.appeal = appeal
            self.availableActions = availableActions
            self.cursor = cursor
            self.reports = reports
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsSubjectViewDetail.Subject {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("com.atproto.repo.strongRef") { return .comAtprotoRepoStrongRefMember(try Bluesky.ComAtprotoRepoStrongRefMember.coder.parse(json: json)) }
                if json.isObject && json["$type"] == .string("com.atproto.admin.defs#repoRef") { return .comAtprotoAdminDefsRepoRef(try Bluesky.ComAtprotoAdminDefsRepoRef.coder.parse(json: json)) }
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

extension Bluesky.ToolsOzoneInboxDefsSubjectViewDetail {
    public enum Subject: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoAdminDefsRepoRef(Bluesky.ComAtprotoAdminDefsRepoRef)
        indirect case comAtprotoRepoStrongRefMember(Bluesky.ComAtprotoRepoStrongRefMember)
        case other(JSON)
    }
}
