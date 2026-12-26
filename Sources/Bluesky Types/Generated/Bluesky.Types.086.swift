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
    public struct ToolsOzoneInboxDefsSubjectView: Hashable, Sendable, JSON.Coded {
        public var src: Coder::Coder.Text<W3C.DID>
        public var subject: Bluesky.ToolsOzoneInboxDefsSubjectView.Subject
        public var enforcement: Bluesky.ToolsOzoneInboxDefsEnforcementView
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("isRead")
        public var isRead: Bool
        public var appeal: Bluesky.ToolsOzoneInboxDefsAppealView?
        @Named("availableActions")
        public var availableActions: [String]?
        @Named("latestAction")
        public var latestAction: Bluesky.ToolsOzoneInboxDefsActionView?
        @Named("actionCount")
        public var actionCount: Int64?

        public init(
            src: Coder::Coder.Text<W3C.DID>,
            subject: Bluesky.ToolsOzoneInboxDefsSubjectView.Subject,
            enforcement: Bluesky.ToolsOzoneInboxDefsEnforcementView,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            isRead: Bool,
            appeal: Bluesky.ToolsOzoneInboxDefsAppealView? = nil,
            availableActions: [String]? = nil,
            latestAction: Bluesky.ToolsOzoneInboxDefsActionView? = nil,
            actionCount: Int64? = nil
        ) {
            self.src = src
            self.subject = subject
            self.enforcement = enforcement
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.isRead = isRead
            self.appeal = appeal
            self.availableActions = availableActions
            self.latestAction = latestAction
            self.actionCount = actionCount
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsSubjectView.Subject {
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

extension Bluesky.ToolsOzoneInboxDefsSubjectView {
    public enum Subject: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoAdminDefsRepoRef(Bluesky.ComAtprotoAdminDefsRepoRef)
        indirect case comAtprotoRepoStrongRefMember(Bluesky.ComAtprotoRepoStrongRefMember)
        case other(JSON)
    }
}
