public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationEmitEventReportAction: Hashable, Sendable, JSON.Coded {
        public var ids: [Int64]?
        public var types: [String]?
        public var all: Bool?
        @Named("allOwned")
        public var allOwned: Bool?
        public var subjects: [Bluesky.ToolsOzoneModerationEmitEventReportAction.Subjects]?
        @Named("subjectTypes")
        public var subjectTypes: [Bluesky.ToolsOzoneModerationEmitEventReportAction.SubjectTypes]?
        public var note: String?
        @Named("isAutomated")
        public var isAutomated: Bool?

        public init(
            ids: [Int64]? = nil,
            types: [String]? = nil,
            all: Bool? = nil,
            allOwned: Bool? = nil,
            subjects: [Bluesky.ToolsOzoneModerationEmitEventReportAction.Subjects]? = nil,
            subjectTypes: [Bluesky.ToolsOzoneModerationEmitEventReportAction.SubjectTypes]? = nil,
            note: String? = nil,
            isAutomated: Bool? = nil
        ) {
            self.ids = ids
            self.types = types
            self.all = all
            self.allOwned = allOwned
            self.subjects = subjects
            self.subjectTypes = subjectTypes
            self.note = note
            self.isAutomated = isAutomated
        }
    }
}

extension Bluesky.ToolsOzoneModerationEmitEventReportAction.Subjects {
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

extension Bluesky.ToolsOzoneModerationEmitEventReportAction.SubjectTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "record": .record
            case "message": .message
            case "conversation": .conversation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .record: "record"
        case .message: "message"
        case .conversation: "conversation"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneModerationEmitEventReportAction {
    public enum Subjects: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoAdminDefsRepoRef(Bluesky.ComAtprotoAdminDefsRepoRef)
        indirect case comAtprotoRepoStrongRefMember(Bluesky.ComAtprotoRepoStrongRefMember)
        case other(JSON)
    }
}

extension Bluesky.ToolsOzoneModerationEmitEventReportAction {
    public enum SubjectTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case record
        case message
        case conversation
        case other(String)
    }
}
