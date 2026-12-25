import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxListReportsReportView: Hashable, Sendable, JSON.Coded {
        public var src: String
        public var id: Int64
        @Named("isRead")
        public var isRead: Bool
        @Named("reasonType")
        public var reasonType: String
        public var subject: Bluesky.ToolsOzoneInboxListReportsReportView.Subject
        public var status: Bluesky.ToolsOzoneInboxListReportsReportView.Status
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var reason: String?
        @Named("lastActionTaken")
        public var lastActionTaken: String?
        public var scope: Bluesky.ToolsOzoneInboxListReportsReportView.Scope?

        public init(
            src: String,
            id: Int64,
            isRead: Bool,
            reasonType: String,
            subject: Bluesky.ToolsOzoneInboxListReportsReportView.Subject,
            status: Bluesky.ToolsOzoneInboxListReportsReportView.Status,
            createdAt: String,
            updatedAt: String,
            reason: String? = nil,
            lastActionTaken: String? = nil,
            scope: Bluesky.ToolsOzoneInboxListReportsReportView.Scope? = nil
        ) {
            self.src = src
            self.id = id
            self.isRead = isRead
            self.reasonType = reasonType
            self.subject = subject
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.reason = reason
            self.lastActionTaken = lastActionTaken
            self.scope = scope
        }
    }
}

extension Bluesky.ToolsOzoneInboxListReportsReportView {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case network
        case app
        case labelOnly
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "network": .network
                case "app": .app
                case "labelOnly": .labelOnly
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .network: "network"
            case .app: "app"
            case .labelOnly: "labelOnly"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.ToolsOzoneInboxListReportsReportView {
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

extension Bluesky.ToolsOzoneInboxListReportsReportView {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case pending
        case resolved
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "pending": .pending
                case "resolved": .resolved
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .pending: "pending"
            case .resolved: "resolved"
            case .other(let value): value
            }
        }
    }
}
