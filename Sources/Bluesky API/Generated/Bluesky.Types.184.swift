import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationEmitEventsSubjectEntry: Hashable, Sendable, JSON.Coded {
        public var subject: Bluesky.ToolsOzoneModerationEmitEventsSubjectEntry.Subject
        @Named("subjectBlobCids")
        public var subjectBlobCids: [String]?
        @Named("externalId")
        public var externalId: String?
        @Named("reportAction")
        public var reportAction: Bluesky.ToolsOzoneModerationEmitEventReportAction?

        public init(
            subject: Bluesky.ToolsOzoneModerationEmitEventsSubjectEntry.Subject,
            subjectBlobCids: [String]? = nil,
            externalId: String? = nil,
            reportAction: Bluesky.ToolsOzoneModerationEmitEventReportAction? = nil
        ) {
            self.subject = subject
            self.subjectBlobCids = subjectBlobCids
            self.externalId = externalId
            self.reportAction = reportAction
        }
    }
}

extension Bluesky.ToolsOzoneModerationEmitEventsSubjectEntry {
    public enum Subject: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoAdminDefsRepoRef(Bluesky.ComAtprotoAdminDefsRepoRef)
        indirect case comAtprotoRepoStrongRefMember(Bluesky.ComAtprotoRepoStrongRefMember)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("com.atproto.repo.strongRef") {
                        return .comAtprotoRepoStrongRefMember(try Bluesky.ComAtprotoRepoStrongRefMember.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("com.atproto.admin.defs#repoRef") {
                        return .comAtprotoAdminDefsRepoRef(try Bluesky.ComAtprotoAdminDefsRepoRef.coder.parse(json: json))
                    }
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
}
