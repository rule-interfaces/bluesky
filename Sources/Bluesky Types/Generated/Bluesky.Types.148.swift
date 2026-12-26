public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxDefsReportRef: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneInboxDefsReportRef.TypeValue
        @Named("reportId")
        public var reportId: Int64
        public var subject: Bluesky.ToolsOzoneInboxDefsReportRef.Subject?
        public var status: Bluesky.ToolsOzoneInboxDefsReportRef.Status?

        public init(reportId: Int64, subject: Bluesky.ToolsOzoneInboxDefsReportRef.Subject? = nil, status: Bluesky.ToolsOzoneInboxDefsReportRef.Status? = nil) {
            self.reportId = reportId
            self.subject = subject
            self.status = status
            self.type = .toolsOzoneInboxDefsReportRef
        }

        private init(
            type: Bluesky.ToolsOzoneInboxDefsReportRef.TypeValue,
            reportId: Int64,
            subject: Bluesky.ToolsOzoneInboxDefsReportRef.Subject?,
            status: Bluesky.ToolsOzoneInboxDefsReportRef.Status?
        ) {
            self.type = type
            self.reportId = reportId
            self.subject = subject
            self.status = status
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsReportRef.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneInboxDefsReportRef.Subject {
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

extension Bluesky.ToolsOzoneInboxDefsReportRef.Status {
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

extension Bluesky.ToolsOzoneInboxDefsReportRef {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneInboxDefsReportRef = "tools.ozone.inbox.defs#reportRef"
    }
}

extension Bluesky.ToolsOzoneInboxDefsReportRef {
    public enum Subject: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoAdminDefsRepoRef(Bluesky.ComAtprotoAdminDefsRepoRef)
        indirect case comAtprotoRepoStrongRefMember(Bluesky.ComAtprotoRepoStrongRefMember)
        case other(JSON)
    }
}

extension Bluesky.ToolsOzoneInboxDefsReportRef {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case resolved
        case other(String)
    }
}
