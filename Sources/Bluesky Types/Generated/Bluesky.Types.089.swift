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
    public struct ToolsOzoneInboxGetReportReportView: Hashable, Sendable, JSON.Coded {
        public var src: Coder::Coder.Text<W3C.DID>
        public var id: Int64
        @Named("reasonType")
        public var reasonType: String
        public var subject: Bluesky.ToolsOzoneInboxGetReportReportView.Subject
        public var status: Bluesky.ToolsOzoneInboxGetReportReportView.Status
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var reason: String?
        public var record: JSON?
        @Named("accountStatus")
        public var accountStatus: Bluesky.ToolsOzoneInboxGetReportAccountStatus?
        @Named("subjectStatus")
        public var subjectStatus: Bluesky.ToolsOzoneInboxGetReportRecordStatus?

        public init(
            src: Coder::Coder.Text<W3C.DID>,
            id: Int64,
            reasonType: String,
            subject: Bluesky.ToolsOzoneInboxGetReportReportView.Subject,
            status: Bluesky.ToolsOzoneInboxGetReportReportView.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            reason: String? = nil,
            record: JSON? = nil,
            accountStatus: Bluesky.ToolsOzoneInboxGetReportAccountStatus? = nil,
            subjectStatus: Bluesky.ToolsOzoneInboxGetReportRecordStatus? = nil
        ) {
            self.src = src
            self.id = id
            self.reasonType = reasonType
            self.subject = subject
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.reason = reason
            self.record = record
            self.accountStatus = accountStatus
            self.subjectStatus = subjectStatus
        }
    }
}

extension Bluesky.ToolsOzoneInboxGetReportReportView.Subject {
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

extension Bluesky.ToolsOzoneInboxGetReportReportView.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "resolved": .resolved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .resolved: "resolved"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneInboxGetReportReportView {
    public enum Subject: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoAdminDefsRepoRef(Bluesky.ComAtprotoAdminDefsRepoRef)
        indirect case comAtprotoRepoStrongRefMember(Bluesky.ComAtprotoRepoStrongRefMember)
        indirect case chatBskyConvoDefsMessageRef(Bluesky.ChatBskyConvoDefsMessageRef)
        indirect case chatBskyConvoDefsConvoRef(Bluesky.ChatBskyConvoDefsConvoRef)
        case other(JSON)
    }
}

extension Bluesky.ToolsOzoneInboxGetReportReportView {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case resolved
        case other(String)
    }
}
