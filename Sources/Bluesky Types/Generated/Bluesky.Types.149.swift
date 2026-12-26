public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxDefsSubjectRef: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneInboxDefsSubjectRef.TypeValue
        public var subject: Bluesky.ToolsOzoneInboxDefsSubjectRef.Subject
        @Named("appealOutcome")
        public var appealOutcome: Bluesky.ToolsOzoneInboxDefsSubjectRef.AppealOutcome?
        @Named("actionType")
        public var actionType: String?
        @Named("actionId")
        public var actionId: Int64?

        public init(
            subject: Bluesky.ToolsOzoneInboxDefsSubjectRef.Subject,
            appealOutcome: Bluesky.ToolsOzoneInboxDefsSubjectRef.AppealOutcome? = nil,
            actionType: String? = nil,
            actionId: Int64? = nil
        ) {
            self.subject = subject
            self.appealOutcome = appealOutcome
            self.actionType = actionType
            self.actionId = actionId
            self.type = .toolsOzoneInboxDefsSubjectRef
        }

        private init(
            type: Bluesky.ToolsOzoneInboxDefsSubjectRef.TypeValue,
            subject: Bluesky.ToolsOzoneInboxDefsSubjectRef.Subject,
            appealOutcome: Bluesky.ToolsOzoneInboxDefsSubjectRef.AppealOutcome?,
            actionType: String?,
            actionId: Int64?
        ) {
            self.type = type
            self.subject = subject
            self.appealOutcome = appealOutcome
            self.actionType = actionType
            self.actionId = actionId
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsSubjectRef.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneInboxDefsSubjectRef.AppealOutcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "denied": .denied
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .denied: "denied"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsSubjectRef.Subject {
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

extension Bluesky.ToolsOzoneInboxDefsSubjectRef {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneInboxDefsSubjectRef = "tools.ozone.inbox.defs#subjectRef"
    }
}

extension Bluesky.ToolsOzoneInboxDefsSubjectRef {
    public enum AppealOutcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case denied
        case other(String)
    }
}

extension Bluesky.ToolsOzoneInboxDefsSubjectRef {
    public enum Subject: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoAdminDefsRepoRef(Bluesky.ComAtprotoAdminDefsRepoRef)
        indirect case comAtprotoRepoStrongRefMember(Bluesky.ComAtprotoRepoStrongRefMember)
        case other(JSON)
    }
}
