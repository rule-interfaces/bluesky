public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationEmitEventsFailedEvent: Hashable, Sendable, JSON.Coded {
        public var error: String
        public var subject: Bluesky.ToolsOzoneModerationEmitEventsFailedEvent.Subject
        @Named("errorName")
        public var errorName: Bluesky.ToolsOzoneModerationEmitEventsFailedEvent.ErrorName?

        public init(error: String, subject: Bluesky.ToolsOzoneModerationEmitEventsFailedEvent.Subject, errorName: Bluesky.ToolsOzoneModerationEmitEventsFailedEvent.ErrorName? = nil) {
            self.error = error
            self.subject = subject
            self.errorName = errorName
        }
    }
}

extension Bluesky.ToolsOzoneModerationEmitEventsFailedEvent.ErrorName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "InvalidSubject": .invalidSubject
            case "SubjectHasAction": .subjectHasAction
            case "AlreadyTakendown": .alreadyTakendown
            case "NotTakendown": .notTakendown
            case "DuplicateExternalId": .duplicateExternalId
            case "InvalidConfiguration": .invalidConfiguration
            case "InvalidRequest": .invalidRequest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invalidSubject: "InvalidSubject"
        case .subjectHasAction: "SubjectHasAction"
        case .alreadyTakendown: "AlreadyTakendown"
        case .notTakendown: "NotTakendown"
        case .duplicateExternalId: "DuplicateExternalId"
        case .invalidConfiguration: "InvalidConfiguration"
        case .invalidRequest: "InvalidRequest"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneModerationEmitEventsFailedEvent.Subject {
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

extension Bluesky.ToolsOzoneModerationEmitEventsFailedEvent {
    public enum ErrorName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalidSubject
        case subjectHasAction
        case alreadyTakendown
        case notTakendown
        case duplicateExternalId
        case invalidConfiguration
        case invalidRequest
        case other(String)
    }
}

extension Bluesky.ToolsOzoneModerationEmitEventsFailedEvent {
    public enum Subject: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoAdminDefsRepoRef(Bluesky.ComAtprotoAdminDefsRepoRef)
        indirect case comAtprotoRepoStrongRefMember(Bluesky.ComAtprotoRepoStrongRefMember)
        case other(JSON)
    }
}
