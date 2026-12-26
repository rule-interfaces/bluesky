public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_Form
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import W3C_DID
import W3C_DID_Form
import W3C_DID_JSON

extension BlueskyContracts3.Tools.Ozone {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Moderation: Moderation.Interface, Sendable {
        public protocol Interface {
            func cancelScheduledActions(
                _ request: BlueskyContracts3.Tools.Ozone.Moderation.Request.CancelScheduledActions
            ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneModerationCancelScheduledActionsCancellationResults
            func emitEvent(_ request: BlueskyContracts3.Tools.Ozone.Moderation.Request.EmitEvent) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneModerationDefsModEventView
            func emitEvents(_ request: BlueskyContracts3.Tools.Ozone.Moderation.Request.EmitEvents) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Moderation.Reply.EmitEvents
            func getAccountPreferences(
                _ query: BlueskyContracts3.Tools.Ozone.Moderation.Request.GetAccountPreferencesQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Moderation.Reply.GetAccountPreferences
            func getAccountTimeline(
                _ query: BlueskyContracts3.Tools.Ozone.Moderation.Request.GetAccountTimelineQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Moderation.Reply.GetAccountTimeline
            func getEvent(_ query: BlueskyContracts3.Tools.Ozone.Moderation.Request.GetEventQuery) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneModerationDefsModEventViewDetail
            func getRecord(_ query: BlueskyContracts3.Tools.Ozone.Moderation.Request.GetRecordQuery) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneModerationDefsRecordViewDetail
            func getRecords(_ query: BlueskyContracts3.Tools.Ozone.Moderation.Request.GetRecordsQuery) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Moderation.Reply.GetRecords
            func getRepo(_ query: BlueskyContracts3.Tools.Ozone.Moderation.Request.GetRepoQuery) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneModerationDefsRepoViewDetail
            func getReporterStats(
                _ query: BlueskyContracts3.Tools.Ozone.Moderation.Request.GetReporterStatsQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Moderation.Reply.GetReporterStats
            func getRepos(_ query: BlueskyContracts3.Tools.Ozone.Moderation.Request.GetReposQuery) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Moderation.Reply.GetRepos
            func getSubjects(_ query: BlueskyContracts3.Tools.Ozone.Moderation.Request.GetSubjectsQuery) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Moderation.Reply.GetSubjects
            func listScheduledActions(
                _ request: BlueskyContracts3.Tools.Ozone.Moderation.Request.ListScheduledActions
            ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Moderation.Reply.ListScheduledActions
            func queryEvents(_ query: BlueskyContracts3.Tools.Ozone.Moderation.Request.QueryEventsQuery) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Moderation.Reply.QueryEvents
            func queryStatuses(
                _ query: BlueskyContracts3.Tools.Ozone.Moderation.Request.QueryStatusesQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Moderation.Reply.QueryStatuses
            func scheduleAction(
                _ request: BlueskyContracts3.Tools.Ozone.Moderation.Request.ScheduleAction
            ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneModerationScheduleActionScheduledActionResults
            func searchRepos(_ query: BlueskyContracts3.Tools.Ozone.Moderation.Request.SearchReposQuery) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Moderation.Reply.SearchRepos
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation: HTTP.Interface {}

extension BlueskyContracts3.Tools.Ozone.Moderation.CancelScheduledActions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.moderation.cancelScheduledActions"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Moderation.Request.CancelScheduledActions.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.EmitEvent: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.moderation.emitEvent"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Moderation.Request.EmitEvent.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.EmitEvents: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.moderation.emitEvents"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Moderation.Request.EmitEvents.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.GetAccountPreferences: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.moderation.getAccountPreferences"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Moderation.Request.GetAccountPreferencesQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.GetAccountTimeline: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.moderation.getAccountTimeline"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Moderation.Request.GetAccountTimelineQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.GetEvent: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.moderation.getEvent"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Moderation.Request.GetEventQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.GetRecord: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.moderation.getRecord"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Moderation.Request.GetRecordQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.GetRecords: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.moderation.getRecords"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Moderation.Request.GetRecordsQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.GetRepo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.moderation.getRepo"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Moderation.Request.GetRepoQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.GetReporterStats: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.moderation.getReporterStats"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Moderation.Request.GetReporterStatsQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.GetRepos: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.moderation.getRepos"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Moderation.Request.GetReposQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.GetSubjects: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.moderation.getSubjects"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Moderation.Request.GetSubjectsQuery.self).atLeast(1, "subjects") { $0.subjects.count }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.ListScheduledActions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.moderation.listScheduledActions"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Moderation.Request.ListScheduledActions.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.QueryEvents: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.moderation.queryEvents"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Moderation.Request.QueryEventsQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.QueryStatuses: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.moderation.queryStatuses"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Moderation.Request.QueryStatusesQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.ScheduleAction: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.moderation.scheduleAction"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Moderation.Request.ScheduleAction.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.SearchRepos: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.moderation.searchRepos"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Moderation.Request.SearchReposQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation {
    public enum Request {}
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelScheduledActions: Hashable, Sendable, JSON.Coded {
        public var subjects: [Coder::Coder.Text<W3C.DID>]
        public var comment: String?

        public init(subjects: [Coder::Coder.Text<W3C.DID>], comment: String? = nil) {
            self.subjects = subjects
            self.comment = comment
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmitEvent: Hashable, Sendable, JSON.Coded {
        public var event: BlueskyContracts3.Tools.Ozone.Moderation.Request.EmitEvent.Event
        public var subject: BlueskyContracts3.Tools.Ozone.Moderation.Request.EmitEvent.Subject
        @Named("createdBy")
        public var createdBy: Coder::Coder.Text<W3C.DID>
        @Named("subjectBlobCids")
        public var subjectBlobCids: [Coder::Coder.Text<Bluesky.ATProtocol.CID>]?
        @Named("modTool")
        public var modTool: Bluesky.ToolsOzoneModerationDefsModTool?
        @Named("externalId")
        public var externalId: String?
        @Named("reportAction")
        public var reportAction: Bluesky.ToolsOzoneModerationEmitEventReportAction?

        public init(
            event: BlueskyContracts3.Tools.Ozone.Moderation.Request.EmitEvent.Event,
            subject: BlueskyContracts3.Tools.Ozone.Moderation.Request.EmitEvent.Subject,
            createdBy: Coder::Coder.Text<W3C.DID>,
            subjectBlobCids: [Coder::Coder.Text<Bluesky.ATProtocol.CID>]? = nil,
            modTool: Bluesky.ToolsOzoneModerationDefsModTool? = nil,
            externalId: String? = nil,
            reportAction: Bluesky.ToolsOzoneModerationEmitEventReportAction? = nil
        ) {
            self.event = event
            self.subject = subject
            self.createdBy = createdBy
            self.subjectBlobCids = subjectBlobCids
            self.modTool = modTool
            self.externalId = externalId
            self.reportAction = reportAction
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmitEvents: Hashable, Sendable, JSON.Coded {
        public var event: BlueskyContracts3.Tools.Ozone.Moderation.Request.EmitEvents.Event
        public var subjects: [Bluesky.ToolsOzoneModerationEmitEventsSubjectEntry]
        @Named("createdBy")
        public var createdBy: Coder::Coder.Text<W3C.DID>
        @Named("modTool")
        public var modTool: Bluesky.ToolsOzoneModerationDefsModTool?

        public init(
            event: BlueskyContracts3.Tools.Ozone.Moderation.Request.EmitEvents.Event,
            subjects: [Bluesky.ToolsOzoneModerationEmitEventsSubjectEntry],
            createdBy: Coder::Coder.Text<W3C.DID>,
            modTool: Bluesky.ToolsOzoneModerationDefsModTool? = nil
        ) {
            self.event = event
            self.subjects = subjects
            self.createdBy = createdBy
            self.modTool = modTool
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountPreferencesQuery: Hashable, Sendable, Form.Coded {
        public var did: Coder::Coder.Text<W3C.DID>

        public init(did: Coder::Coder.Text<W3C.DID>) {
            self.did = did
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountTimelineQuery: Hashable, Sendable, Form.Coded {
        public var did: Coder::Coder.Text<W3C.DID>

        public init(did: Coder::Coder.Text<W3C.DID>) {
            self.did = did
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetEventQuery: Hashable, Sendable, Form.Coded {
        public var id: Int64

        public init(id: Int64) {
            self.id = id
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRecordQuery: Hashable, Sendable, Form.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>?

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil) {
            self.uri = uri
            self.cid = cid
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRecordsQuery: Hashable, Sendable, Form.Coded {
        public var uris: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]

        public init(uris: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]) {
            self.uris = uris
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRepoQuery: Hashable, Sendable, Form.Coded {
        public var did: Coder::Coder.Text<W3C.DID>

        public init(did: Coder::Coder.Text<W3C.DID>) {
            self.did = did
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetReporterStatsQuery: Hashable, Sendable, Form.Coded {
        public var dids: [Coder::Coder.Text<W3C.DID>]

        public init(dids: [Coder::Coder.Text<W3C.DID>]) {
            self.dids = dids
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetReposQuery: Hashable, Sendable, Form.Coded {
        public var dids: [Coder::Coder.Text<W3C.DID>]

        public init(dids: [Coder::Coder.Text<W3C.DID>]) {
            self.dids = dids
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSubjectsQuery: Hashable, Sendable, Form.Coded {
        public var subjects: [String]

        public init(subjects: [String]) {
            self.subjects = subjects
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListScheduledActions: Hashable, Sendable, JSON.Coded {
        public var statuses: [BlueskyContracts3.Tools.Ozone.Moderation.Request.ListScheduledActions.Statuses]
        @Named("startsAfter")
        public var startsAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("endsBefore")
        public var endsBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var subjects: [Coder::Coder.Text<W3C.DID>]?
        public var limit: Int64?
        public var cursor: String?

        public init(
            statuses: [BlueskyContracts3.Tools.Ozone.Moderation.Request.ListScheduledActions.Statuses],
            startsAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endsBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            subjects: [Coder::Coder.Text<W3C.DID>]? = nil,
            limit: Int64? = nil,
            cursor: String? = nil
        ) {
            self.statuses = statuses
            self.startsAfter = startsAfter
            self.endsBefore = endsBefore
            self.subjects = subjects
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct QueryEventsQuery: Hashable, Sendable, Form.Coded {
        public var types: [String]?
        @Named("createdBy")
        public var createdBy: Coder::Coder.Text<W3C.DID>?
        @Named("sortDirection")
        public var sortDirection: BlueskyContracts3.Tools.Ozone.Moderation.Request.QueryEventsQuery.SortDirection?
        @Named("createdAfter")
        public var createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdBefore")
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var subject: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var collections: [Coder::Coder.Text<Bluesky.ATProtocol.NSID>]?
        @Named("subjectType")
        public var subjectType: String?
        @Named("includeAllUserRecords")
        public var includeAllUserRecords: Bool?
        public var limit: Int64?
        @Named("hasComment")
        public var hasComment: Bool?
        public var comment: String?
        @Named("addedLabels")
        public var addedLabels: [String]?
        @Named("removedLabels")
        public var removedLabels: [String]?
        @Named("addedTags")
        public var addedTags: [String]?
        @Named("removedTags")
        public var removedTags: [String]?
        @Named("reportTypes")
        public var reportTypes: [String]?
        public var policies: [String]?
        @Named("modTool")
        public var modTool: [String]?
        @Named("batchId")
        public var batchId: String?
        @Named("ageAssuranceState")
        public var ageAssuranceState: String?
        @Named("withStrike")
        public var withStrike: Bool?
        public var cursor: String?

        public init(
            types: [String]? = nil,
            createdBy: Coder::Coder.Text<W3C.DID>? = nil,
            sortDirection: BlueskyContracts3.Tools.Ozone.Moderation.Request.QueryEventsQuery.SortDirection? = nil,
            createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            subject: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            collections: [Coder::Coder.Text<Bluesky.ATProtocol.NSID>]? = nil,
            subjectType: String? = nil,
            includeAllUserRecords: Bool? = nil,
            limit: Int64? = nil,
            hasComment: Bool? = nil,
            comment: String? = nil,
            addedLabels: [String]? = nil,
            removedLabels: [String]? = nil,
            addedTags: [String]? = nil,
            removedTags: [String]? = nil,
            reportTypes: [String]? = nil,
            policies: [String]? = nil,
            modTool: [String]? = nil,
            batchId: String? = nil,
            ageAssuranceState: String? = nil,
            withStrike: Bool? = nil,
            cursor: String? = nil
        ) {
            self.types = types
            self.createdBy = createdBy
            self.sortDirection = sortDirection
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.subject = subject
            self.collections = collections
            self.subjectType = subjectType
            self.includeAllUserRecords = includeAllUserRecords
            self.limit = limit
            self.hasComment = hasComment
            self.comment = comment
            self.addedLabels = addedLabels
            self.removedLabels = removedLabels
            self.addedTags = addedTags
            self.removedTags = removedTags
            self.reportTypes = reportTypes
            self.policies = policies
            self.modTool = modTool
            self.batchId = batchId
            self.ageAssuranceState = ageAssuranceState
            self.withStrike = withStrike
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct QueryStatusesQuery: Hashable, Sendable, Form.Coded {
        @Named("queueCount")
        public var queueCount: Int64?
        @Named("queueIndex")
        public var queueIndex: Int64?
        @Named("queueSeed")
        public var queueSeed: String?
        @Named("includeAllUserRecords")
        public var includeAllUserRecords: Bool?
        public var subject: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var comment: String?
        @Named("reportedAfter")
        public var reportedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("reportedBefore")
        public var reportedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("reviewedAfter")
        public var reviewedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("hostingDeletedAfter")
        public var hostingDeletedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("hostingDeletedBefore")
        public var hostingDeletedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("hostingUpdatedAfter")
        public var hostingUpdatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("hostingUpdatedBefore")
        public var hostingUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("hostingStatuses")
        public var hostingStatuses: [String]?
        @Named("reviewedBefore")
        public var reviewedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("includeMuted")
        public var includeMuted: Bool?
        @Named("onlyMuted")
        public var onlyMuted: Bool?
        @Named("reviewState")
        public var reviewState: String?
        @Named("ignoreSubjects")
        public var ignoreSubjects: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        @Named("lastReviewedBy")
        public var lastReviewedBy: Coder::Coder.Text<W3C.DID>?
        @Named("sortField")
        public var sortField: BlueskyContracts3.Tools.Ozone.Moderation.Request.QueryStatusesQuery.SortField?
        @Named("sortDirection")
        public var sortDirection: BlueskyContracts3.Tools.Ozone.Moderation.Request.QueryStatusesQuery.SortDirection?
        public var takendown: Bool?
        public var appealed: Bool?
        public var limit: Int64?
        public var tags: [String]?
        @Named("excludeTags")
        public var excludeTags: [String]?
        public var cursor: String?
        public var collections: [Coder::Coder.Text<Bluesky.ATProtocol.NSID>]?
        @Named("subjectType")
        public var subjectType: String?
        @Named("minPriorityScore")
        public var minPriorityScore: Int64?
        @Named("minStrikeCount")
        public var minStrikeCount: Int64?
        @Named("ageAssuranceState")
        public var ageAssuranceState: String?

        public init(
            queueCount: Int64? = nil,
            queueIndex: Int64? = nil,
            queueSeed: String? = nil,
            includeAllUserRecords: Bool? = nil,
            subject: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            comment: String? = nil,
            reportedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            reportedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            reviewedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hostingDeletedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hostingDeletedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hostingUpdatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hostingUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hostingStatuses: [String]? = nil,
            reviewedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            includeMuted: Bool? = nil,
            onlyMuted: Bool? = nil,
            reviewState: String? = nil,
            ignoreSubjects: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            lastReviewedBy: Coder::Coder.Text<W3C.DID>? = nil,
            sortField: BlueskyContracts3.Tools.Ozone.Moderation.Request.QueryStatusesQuery.SortField? = nil,
            sortDirection: BlueskyContracts3.Tools.Ozone.Moderation.Request.QueryStatusesQuery.SortDirection? = nil,
            takendown: Bool? = nil,
            appealed: Bool? = nil,
            limit: Int64? = nil,
            tags: [String]? = nil,
            excludeTags: [String]? = nil,
            cursor: String? = nil,
            collections: [Coder::Coder.Text<Bluesky.ATProtocol.NSID>]? = nil,
            subjectType: String? = nil,
            minPriorityScore: Int64? = nil,
            minStrikeCount: Int64? = nil,
            ageAssuranceState: String? = nil
        ) {
            self.queueCount = queueCount
            self.queueIndex = queueIndex
            self.queueSeed = queueSeed
            self.includeAllUserRecords = includeAllUserRecords
            self.subject = subject
            self.comment = comment
            self.reportedAfter = reportedAfter
            self.reportedBefore = reportedBefore
            self.reviewedAfter = reviewedAfter
            self.hostingDeletedAfter = hostingDeletedAfter
            self.hostingDeletedBefore = hostingDeletedBefore
            self.hostingUpdatedAfter = hostingUpdatedAfter
            self.hostingUpdatedBefore = hostingUpdatedBefore
            self.hostingStatuses = hostingStatuses
            self.reviewedBefore = reviewedBefore
            self.includeMuted = includeMuted
            self.onlyMuted = onlyMuted
            self.reviewState = reviewState
            self.ignoreSubjects = ignoreSubjects
            self.lastReviewedBy = lastReviewedBy
            self.sortField = sortField
            self.sortDirection = sortDirection
            self.takendown = takendown
            self.appealed = appealed
            self.limit = limit
            self.tags = tags
            self.excludeTags = excludeTags
            self.cursor = cursor
            self.collections = collections
            self.subjectType = subjectType
            self.minPriorityScore = minPriorityScore
            self.minStrikeCount = minStrikeCount
            self.ageAssuranceState = ageAssuranceState
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleAction: Hashable, Sendable, JSON.Coded {
        public var action: Bluesky.ToolsOzoneModerationScheduleActionTakedown
        public var subjects: [Coder::Coder.Text<W3C.DID>]
        @Named("createdBy")
        public var createdBy: Coder::Coder.Text<W3C.DID>
        public var scheduling: Bluesky.ToolsOzoneModerationScheduleActionSchedulingConfig
        @Named("modTool")
        public var modTool: Bluesky.ToolsOzoneModerationDefsModTool?

        public init(
            action: Bluesky.ToolsOzoneModerationScheduleActionTakedown,
            subjects: [Coder::Coder.Text<W3C.DID>],
            createdBy: Coder::Coder.Text<W3C.DID>,
            scheduling: Bluesky.ToolsOzoneModerationScheduleActionSchedulingConfig,
            modTool: Bluesky.ToolsOzoneModerationDefsModTool? = nil
        ) {
            self.action = action
            self.subjects = subjects
            self.createdBy = createdBy
            self.scheduling = scheduling
            self.modTool = modTool
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchReposQuery: Hashable, Sendable, Form.Coded {
        public var term: String?
        public var q: String?
        public var limit: Int64?
        public var cursor: String?

        public init(term: String? = nil, q: String? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.term = term
            self.q = q
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation {
    public enum Reply {}
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmitEvents: Hashable, Sendable, JSON.Coded {
        public var events: [Bluesky.ToolsOzoneModerationDefsModEventView]
        @Named("failedEvents")
        public var failedEvents: [Bluesky.ToolsOzoneModerationEmitEventsFailedEvent]

        public init(events: [Bluesky.ToolsOzoneModerationDefsModEventView], failedEvents: [Bluesky.ToolsOzoneModerationEmitEventsFailedEvent]) {
            self.events = events
            self.failedEvents = failedEvents
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountPreferences: Hashable, Sendable, JSON.Coded {
        public var preferences: [BlueskyContracts3.Tools.Ozone.Moderation.Reply.GetAccountPreferences.Preferences]

        public init(preferences: [BlueskyContracts3.Tools.Ozone.Moderation.Reply.GetAccountPreferences.Preferences]) {
            self.preferences = preferences
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountTimeline: Hashable, Sendable, JSON.Coded {
        public var timeline: [Bluesky.ToolsOzoneModerationGetAccountTimelineTimelineItem]

        public init(timeline: [Bluesky.ToolsOzoneModerationGetAccountTimelineTimelineItem]) {
            self.timeline = timeline
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRecords: Hashable, Sendable, JSON.Coded {
        public var records: [BlueskyContracts3.Tools.Ozone.Moderation.Reply.GetRecords.Records]

        public init(records: [BlueskyContracts3.Tools.Ozone.Moderation.Reply.GetRecords.Records]) {
            self.records = records
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetReporterStats: Hashable, Sendable, JSON.Coded {
        public var stats: [Bluesky.ToolsOzoneModerationDefsReporterStats]

        public init(stats: [Bluesky.ToolsOzoneModerationDefsReporterStats]) {
            self.stats = stats
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRepos: Hashable, Sendable, JSON.Coded {
        public var repos: [BlueskyContracts3.Tools.Ozone.Moderation.Reply.GetRepos.Repos]

        public init(repos: [BlueskyContracts3.Tools.Ozone.Moderation.Reply.GetRepos.Repos]) {
            self.repos = repos
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSubjects: Hashable, Sendable, JSON.Coded {
        public var subjects: [Bluesky.ToolsOzoneModerationDefsSubjectView]

        public init(subjects: [Bluesky.ToolsOzoneModerationDefsSubjectView]) {
            self.subjects = subjects
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListScheduledActions: Hashable, Sendable, JSON.Coded {
        public var actions: [Bluesky.ToolsOzoneModerationDefsScheduledActionView]
        public var cursor: String?

        public init(actions: [Bluesky.ToolsOzoneModerationDefsScheduledActionView], cursor: String? = nil) {
            self.actions = actions
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryEvents: Hashable, Sendable, JSON.Coded {
        public var events: [Bluesky.ToolsOzoneModerationDefsModEventView]
        public var cursor: String?

        public init(events: [Bluesky.ToolsOzoneModerationDefsModEventView], cursor: String? = nil) {
            self.events = events
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryStatuses: Hashable, Sendable, JSON.Coded {
        @Named("subjectStatuses")
        public var subjectStatuses: [Bluesky.ToolsOzoneModerationDefsSubjectStatusView]
        public var cursor: String?

        public init(subjectStatuses: [Bluesky.ToolsOzoneModerationDefsSubjectStatusView], cursor: String? = nil) {
            self.subjectStatuses = subjectStatuses
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchRepos: Hashable, Sendable, JSON.Coded {
        public var repos: [Bluesky.ToolsOzoneModerationDefsRepoView]
        public var cursor: String?

        public init(repos: [Bluesky.ToolsOzoneModerationDefsRepoView], cursor: String? = nil) {
            self.repos = repos
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request.EmitEvent.Event {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#ageAssuranceEvent") {
                    return .toolsOzoneModerationDefsAgeAssuranceEvent(try Bluesky.ToolsOzoneModerationDefsAgeAssuranceEvent.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventLabel") {
                    return .toolsOzoneModerationDefsModEventLabel(try Bluesky.ToolsOzoneModerationDefsModEventLabel.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventTag") {
                    return .toolsOzoneModerationDefsModEventTag(try Bluesky.ToolsOzoneModerationDefsModEventTag.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#accountEvent") {
                    return .toolsOzoneModerationDefsAccountEvent(try Bluesky.ToolsOzoneModerationDefsAccountEvent.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#recordEvent") {
                    return .toolsOzoneModerationDefsRecordEvent(try Bluesky.ToolsOzoneModerationDefsRecordEvent.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#ageAssuranceOverrideEvent") {
                    return .toolsOzoneModerationDefsAgeAssuranceOverrideEvent(try Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventReport") {
                    return .toolsOzoneModerationDefsModEventReport(try Bluesky.ToolsOzoneModerationDefsModEventReport.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventMute") {
                    return .toolsOzoneModerationDefsModEventMute(try Bluesky.ToolsOzoneModerationDefsModEventMute.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventEmail") {
                    return .toolsOzoneModerationDefsModEventEmail(try Bluesky.ToolsOzoneModerationDefsModEventEmail.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#identityEvent") {
                    return .toolsOzoneModerationDefsIdentityEvent(try Bluesky.ToolsOzoneModerationDefsIdentityEvent.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventPriorityScore") {
                    return .toolsOzoneModerationDefsModEventPriorityScore(try Bluesky.ToolsOzoneModerationDefsModEventPriorityScore.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#ageAssurancePurgeEvent") {
                    return .toolsOzoneModerationDefsAgeAssurancePurgeEvent(try Bluesky.ToolsOzoneModerationDefsAgeAssurancePurgeEvent.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#revokeAccountCredentialsEvent") {
                    return .toolsOzoneModerationDefsRevokeAccountCredentialsEvent(try Bluesky.ToolsOzoneModerationDefsRevokeAccountCredentialsEvent.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventTakedown") {
                    return .toolsOzoneModerationDefsModEventTakedown(try Bluesky.ToolsOzoneModerationDefsModEventTakedown.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventAcknowledge") {
                    return .toolsOzoneModerationDefsModEventAcknowledge(try Bluesky.ToolsOzoneModerationDefsModEventAcknowledge.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventEscalate") {
                    return .toolsOzoneModerationDefsModEventEscalate(try Bluesky.ToolsOzoneModerationDefsModEventEscalate.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventComment") {
                    return .toolsOzoneModerationDefsModEventComment(try Bluesky.ToolsOzoneModerationDefsModEventComment.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventUnmute") {
                    return .toolsOzoneModerationDefsModEventUnmute(try Bluesky.ToolsOzoneModerationDefsModEventUnmute.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventMuteReporter") {
                    return .toolsOzoneModerationDefsModEventMuteReporter(try Bluesky.ToolsOzoneModerationDefsModEventMuteReporter.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventUnmuteReporter") {
                    return .toolsOzoneModerationDefsModEventUnmuteReporter(try Bluesky.ToolsOzoneModerationDefsModEventUnmuteReporter.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventReverseTakedown") {
                    return .toolsOzoneModerationDefsModEventReverseTakedown(try Bluesky.ToolsOzoneModerationDefsModEventReverseTakedown.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventResolveAppeal") {
                    return .toolsOzoneModerationDefsModEventResolveAppeal(try Bluesky.ToolsOzoneModerationDefsModEventResolveAppeal.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventDivert") {
                    return .toolsOzoneModerationDefsModEventDivert(try Bluesky.ToolsOzoneModerationDefsModEventDivert.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#scheduleTakedownEvent") {
                    return .toolsOzoneModerationDefsScheduleTakedownEvent(try Bluesky.ToolsOzoneModerationDefsScheduleTakedownEvent.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#cancelScheduledTakedownEvent") {
                    return .toolsOzoneModerationDefsCancelScheduledTakedownEvent(try Bluesky.ToolsOzoneModerationDefsCancelScheduledTakedownEvent.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .toolsOzoneModerationDefsModEventTakedown(let value): try Bluesky.ToolsOzoneModerationDefsModEventTakedown.coder.json(value)
                case .toolsOzoneModerationDefsModEventAcknowledge(let value): try Bluesky.ToolsOzoneModerationDefsModEventAcknowledge.coder.json(value)
                case .toolsOzoneModerationDefsModEventEscalate(let value): try Bluesky.ToolsOzoneModerationDefsModEventEscalate.coder.json(value)
                case .toolsOzoneModerationDefsModEventComment(let value): try Bluesky.ToolsOzoneModerationDefsModEventComment.coder.json(value)
                case .toolsOzoneModerationDefsModEventLabel(let value): try Bluesky.ToolsOzoneModerationDefsModEventLabel.coder.json(value)
                case .toolsOzoneModerationDefsModEventReport(let value): try Bluesky.ToolsOzoneModerationDefsModEventReport.coder.json(value)
                case .toolsOzoneModerationDefsModEventMute(let value): try Bluesky.ToolsOzoneModerationDefsModEventMute.coder.json(value)
                case .toolsOzoneModerationDefsModEventUnmute(let value): try Bluesky.ToolsOzoneModerationDefsModEventUnmute.coder.json(value)
                case .toolsOzoneModerationDefsModEventMuteReporter(let value): try Bluesky.ToolsOzoneModerationDefsModEventMuteReporter.coder.json(value)
                case .toolsOzoneModerationDefsModEventUnmuteReporter(let value): try Bluesky.ToolsOzoneModerationDefsModEventUnmuteReporter.coder.json(value)
                case .toolsOzoneModerationDefsModEventReverseTakedown(let value): try Bluesky.ToolsOzoneModerationDefsModEventReverseTakedown.coder.json(value)
                case .toolsOzoneModerationDefsModEventResolveAppeal(let value): try Bluesky.ToolsOzoneModerationDefsModEventResolveAppeal.coder.json(value)
                case .toolsOzoneModerationDefsModEventEmail(let value): try Bluesky.ToolsOzoneModerationDefsModEventEmail.coder.json(value)
                case .toolsOzoneModerationDefsModEventDivert(let value): try Bluesky.ToolsOzoneModerationDefsModEventDivert.coder.json(value)
                case .toolsOzoneModerationDefsModEventTag(let value): try Bluesky.ToolsOzoneModerationDefsModEventTag.coder.json(value)
                case .toolsOzoneModerationDefsAccountEvent(let value): try Bluesky.ToolsOzoneModerationDefsAccountEvent.coder.json(value)
                case .toolsOzoneModerationDefsIdentityEvent(let value): try Bluesky.ToolsOzoneModerationDefsIdentityEvent.coder.json(value)
                case .toolsOzoneModerationDefsRecordEvent(let value): try Bluesky.ToolsOzoneModerationDefsRecordEvent.coder.json(value)
                case .toolsOzoneModerationDefsModEventPriorityScore(let value): try Bluesky.ToolsOzoneModerationDefsModEventPriorityScore.coder.json(value)
                case .toolsOzoneModerationDefsAgeAssuranceEvent(let value): try Bluesky.ToolsOzoneModerationDefsAgeAssuranceEvent.coder.json(value)
                case .toolsOzoneModerationDefsAgeAssuranceOverrideEvent(let value): try Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent.coder.json(value)
                case .toolsOzoneModerationDefsAgeAssurancePurgeEvent(let value): try Bluesky.ToolsOzoneModerationDefsAgeAssurancePurgeEvent.coder.json(value)
                case .toolsOzoneModerationDefsRevokeAccountCredentialsEvent(let value): try Bluesky.ToolsOzoneModerationDefsRevokeAccountCredentialsEvent.coder.json(value)
                case .toolsOzoneModerationDefsScheduleTakedownEvent(let value): try Bluesky.ToolsOzoneModerationDefsScheduleTakedownEvent.coder.json(value)
                case .toolsOzoneModerationDefsCancelScheduledTakedownEvent(let value): try Bluesky.ToolsOzoneModerationDefsCancelScheduledTakedownEvent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request.EmitEvent.Subject {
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

extension BlueskyContracts3.Tools.Ozone.Moderation.Request.EmitEvent {
    public enum Event: Hashable, Sendable, JSON.Coded {
        indirect case toolsOzoneModerationDefsModEventTakedown(Bluesky.ToolsOzoneModerationDefsModEventTakedown)
        indirect case toolsOzoneModerationDefsModEventAcknowledge(Bluesky.ToolsOzoneModerationDefsModEventAcknowledge)
        indirect case toolsOzoneModerationDefsModEventEscalate(Bluesky.ToolsOzoneModerationDefsModEventEscalate)
        indirect case toolsOzoneModerationDefsModEventComment(Bluesky.ToolsOzoneModerationDefsModEventComment)
        indirect case toolsOzoneModerationDefsModEventLabel(Bluesky.ToolsOzoneModerationDefsModEventLabel)
        indirect case toolsOzoneModerationDefsModEventReport(Bluesky.ToolsOzoneModerationDefsModEventReport)
        indirect case toolsOzoneModerationDefsModEventMute(Bluesky.ToolsOzoneModerationDefsModEventMute)
        indirect case toolsOzoneModerationDefsModEventUnmute(Bluesky.ToolsOzoneModerationDefsModEventUnmute)
        indirect case toolsOzoneModerationDefsModEventMuteReporter(Bluesky.ToolsOzoneModerationDefsModEventMuteReporter)
        indirect case toolsOzoneModerationDefsModEventUnmuteReporter(Bluesky.ToolsOzoneModerationDefsModEventUnmuteReporter)
        indirect case toolsOzoneModerationDefsModEventReverseTakedown(Bluesky.ToolsOzoneModerationDefsModEventReverseTakedown)
        indirect case toolsOzoneModerationDefsModEventResolveAppeal(Bluesky.ToolsOzoneModerationDefsModEventResolveAppeal)
        indirect case toolsOzoneModerationDefsModEventEmail(Bluesky.ToolsOzoneModerationDefsModEventEmail)
        indirect case toolsOzoneModerationDefsModEventDivert(Bluesky.ToolsOzoneModerationDefsModEventDivert)
        indirect case toolsOzoneModerationDefsModEventTag(Bluesky.ToolsOzoneModerationDefsModEventTag)
        indirect case toolsOzoneModerationDefsAccountEvent(Bluesky.ToolsOzoneModerationDefsAccountEvent)
        indirect case toolsOzoneModerationDefsIdentityEvent(Bluesky.ToolsOzoneModerationDefsIdentityEvent)
        indirect case toolsOzoneModerationDefsRecordEvent(Bluesky.ToolsOzoneModerationDefsRecordEvent)
        indirect case toolsOzoneModerationDefsModEventPriorityScore(Bluesky.ToolsOzoneModerationDefsModEventPriorityScore)
        indirect case toolsOzoneModerationDefsAgeAssuranceEvent(Bluesky.ToolsOzoneModerationDefsAgeAssuranceEvent)
        indirect case toolsOzoneModerationDefsAgeAssuranceOverrideEvent(Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent)
        indirect case toolsOzoneModerationDefsAgeAssurancePurgeEvent(Bluesky.ToolsOzoneModerationDefsAgeAssurancePurgeEvent)
        indirect case toolsOzoneModerationDefsRevokeAccountCredentialsEvent(Bluesky.ToolsOzoneModerationDefsRevokeAccountCredentialsEvent)
        indirect case toolsOzoneModerationDefsScheduleTakedownEvent(Bluesky.ToolsOzoneModerationDefsScheduleTakedownEvent)
        indirect case toolsOzoneModerationDefsCancelScheduledTakedownEvent(Bluesky.ToolsOzoneModerationDefsCancelScheduledTakedownEvent)
        case other(JSON)
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request.EmitEvent {
    public enum Subject: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoAdminDefsRepoRef(Bluesky.ComAtprotoAdminDefsRepoRef)
        indirect case comAtprotoRepoStrongRefMember(Bluesky.ComAtprotoRepoStrongRefMember)
        case other(JSON)
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request.EmitEvents.Event {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventLabel") {
                    return .toolsOzoneModerationDefsModEventLabel(try Bluesky.ToolsOzoneModerationDefsModEventLabel.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventTag") {
                    return .toolsOzoneModerationDefsModEventTag(try Bluesky.ToolsOzoneModerationDefsModEventTag.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventReport") {
                    return .toolsOzoneModerationDefsModEventReport(try Bluesky.ToolsOzoneModerationDefsModEventReport.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventEmail") {
                    return .toolsOzoneModerationDefsModEventEmail(try Bluesky.ToolsOzoneModerationDefsModEventEmail.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#revokeAccountCredentialsEvent") {
                    return .toolsOzoneModerationDefsRevokeAccountCredentialsEvent(try Bluesky.ToolsOzoneModerationDefsRevokeAccountCredentialsEvent.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventTakedown") {
                    return .toolsOzoneModerationDefsModEventTakedown(try Bluesky.ToolsOzoneModerationDefsModEventTakedown.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventAcknowledge") {
                    return .toolsOzoneModerationDefsModEventAcknowledge(try Bluesky.ToolsOzoneModerationDefsModEventAcknowledge.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventReverseTakedown") {
                    return .toolsOzoneModerationDefsModEventReverseTakedown(try Bluesky.ToolsOzoneModerationDefsModEventReverseTakedown.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventResolveAppeal") {
                    return .toolsOzoneModerationDefsModEventResolveAppeal(try Bluesky.ToolsOzoneModerationDefsModEventResolveAppeal.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .toolsOzoneModerationDefsModEventTakedown(let value): try Bluesky.ToolsOzoneModerationDefsModEventTakedown.coder.json(value)
                case .toolsOzoneModerationDefsModEventAcknowledge(let value): try Bluesky.ToolsOzoneModerationDefsModEventAcknowledge.coder.json(value)
                case .toolsOzoneModerationDefsModEventLabel(let value): try Bluesky.ToolsOzoneModerationDefsModEventLabel.coder.json(value)
                case .toolsOzoneModerationDefsModEventReport(let value): try Bluesky.ToolsOzoneModerationDefsModEventReport.coder.json(value)
                case .toolsOzoneModerationDefsModEventReverseTakedown(let value): try Bluesky.ToolsOzoneModerationDefsModEventReverseTakedown.coder.json(value)
                case .toolsOzoneModerationDefsModEventResolveAppeal(let value): try Bluesky.ToolsOzoneModerationDefsModEventResolveAppeal.coder.json(value)
                case .toolsOzoneModerationDefsModEventEmail(let value): try Bluesky.ToolsOzoneModerationDefsModEventEmail.coder.json(value)
                case .toolsOzoneModerationDefsModEventTag(let value): try Bluesky.ToolsOzoneModerationDefsModEventTag.coder.json(value)
                case .toolsOzoneModerationDefsRevokeAccountCredentialsEvent(let value): try Bluesky.ToolsOzoneModerationDefsRevokeAccountCredentialsEvent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request.EmitEvents {
    public enum Event: Hashable, Sendable, JSON.Coded {
        indirect case toolsOzoneModerationDefsModEventTakedown(Bluesky.ToolsOzoneModerationDefsModEventTakedown)
        indirect case toolsOzoneModerationDefsModEventAcknowledge(Bluesky.ToolsOzoneModerationDefsModEventAcknowledge)
        indirect case toolsOzoneModerationDefsModEventLabel(Bluesky.ToolsOzoneModerationDefsModEventLabel)
        indirect case toolsOzoneModerationDefsModEventReport(Bluesky.ToolsOzoneModerationDefsModEventReport)
        indirect case toolsOzoneModerationDefsModEventReverseTakedown(Bluesky.ToolsOzoneModerationDefsModEventReverseTakedown)
        indirect case toolsOzoneModerationDefsModEventResolveAppeal(Bluesky.ToolsOzoneModerationDefsModEventResolveAppeal)
        indirect case toolsOzoneModerationDefsModEventEmail(Bluesky.ToolsOzoneModerationDefsModEventEmail)
        indirect case toolsOzoneModerationDefsModEventTag(Bluesky.ToolsOzoneModerationDefsModEventTag)
        indirect case toolsOzoneModerationDefsRevokeAccountCredentialsEvent(Bluesky.ToolsOzoneModerationDefsRevokeAccountCredentialsEvent)
        case other(JSON)
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Reply.GetAccountPreferences.Preferences {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#contentLabelPref") {
                    return .appBskyActorDefsContentLabelPref(try Bluesky.AppBskyActorDefsContentLabelPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#savedFeedsPref") {
                    return .appBskyActorDefsSavedFeedsPref(try Bluesky.AppBskyActorDefsSavedFeedsPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#adultContentPref") {
                    return .appBskyActorDefsAdultContentPref(try Bluesky.AppBskyActorDefsAdultContentPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#savedFeedsPrefV2") {
                    return .appBskyActorDefsSavedFeedsPrefV2(try Bluesky.AppBskyActorDefsSavedFeedsPrefV2.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#feedViewPref") {
                    return .appBskyActorDefsFeedViewPref(try Bluesky.AppBskyActorDefsFeedViewPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#interestsPref") {
                    return .appBskyActorDefsInterestsPref(try Bluesky.AppBskyActorDefsInterestsPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#mutedWordsPref") {
                    return .appBskyActorDefsMutedWordsPref(try Bluesky.AppBskyActorDefsMutedWordsPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#hiddenPostsPref") {
                    return .appBskyActorDefsHiddenPostsPref(try Bluesky.AppBskyActorDefsHiddenPostsPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#labelersPref") {
                    return .appBskyActorDefsLabelersPref(try Bluesky.AppBskyActorDefsLabelersPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#personalDetailsPref") {
                    return .appBskyActorDefsPersonalDetailsPref(try Bluesky.AppBskyActorDefsPersonalDetailsPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#declaredAgePref") {
                    return .appBskyActorDefsDeclaredAgePref(try Bluesky.AppBskyActorDefsDeclaredAgePref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#threadViewPref") {
                    return .appBskyActorDefsThreadViewPref(try Bluesky.AppBskyActorDefsThreadViewPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#bskyAppStatePref") {
                    return .appBskyActorDefsBskyAppStatePref(try Bluesky.AppBskyActorDefsBskyAppStatePref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#postInteractionSettingsPref") {
                    return .appBskyActorDefsPostInteractionSettingsPref(try Bluesky.AppBskyActorDefsPostInteractionSettingsPref.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#verificationPrefs") {
                    return .appBskyActorDefsVerificationPrefs(try Bluesky.AppBskyActorDefsVerificationPrefs.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#liveEventPreferences") {
                    return .appBskyActorDefsLiveEventPreferences(try Bluesky.AppBskyActorDefsLiveEventPreferences.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appBskyActorDefsAdultContentPref(let value): try Bluesky.AppBskyActorDefsAdultContentPref.coder.json(value)
                case .appBskyActorDefsContentLabelPref(let value): try Bluesky.AppBskyActorDefsContentLabelPref.coder.json(value)
                case .appBskyActorDefsSavedFeedsPref(let value): try Bluesky.AppBskyActorDefsSavedFeedsPref.coder.json(value)
                case .appBskyActorDefsSavedFeedsPrefV2(let value): try Bluesky.AppBskyActorDefsSavedFeedsPrefV2.coder.json(value)
                case .appBskyActorDefsPersonalDetailsPref(let value): try Bluesky.AppBskyActorDefsPersonalDetailsPref.coder.json(value)
                case .appBskyActorDefsDeclaredAgePref(let value): try Bluesky.AppBskyActorDefsDeclaredAgePref.coder.json(value)
                case .appBskyActorDefsFeedViewPref(let value): try Bluesky.AppBskyActorDefsFeedViewPref.coder.json(value)
                case .appBskyActorDefsThreadViewPref(let value): try Bluesky.AppBskyActorDefsThreadViewPref.coder.json(value)
                case .appBskyActorDefsInterestsPref(let value): try Bluesky.AppBskyActorDefsInterestsPref.coder.json(value)
                case .appBskyActorDefsMutedWordsPref(let value): try Bluesky.AppBskyActorDefsMutedWordsPref.coder.json(value)
                case .appBskyActorDefsHiddenPostsPref(let value): try Bluesky.AppBskyActorDefsHiddenPostsPref.coder.json(value)
                case .appBskyActorDefsBskyAppStatePref(let value): try Bluesky.AppBskyActorDefsBskyAppStatePref.coder.json(value)
                case .appBskyActorDefsLabelersPref(let value): try Bluesky.AppBskyActorDefsLabelersPref.coder.json(value)
                case .appBskyActorDefsPostInteractionSettingsPref(let value): try Bluesky.AppBskyActorDefsPostInteractionSettingsPref.coder.json(value)
                case .appBskyActorDefsVerificationPrefs(let value): try Bluesky.AppBskyActorDefsVerificationPrefs.coder.json(value)
                case .appBskyActorDefsLiveEventPreferences(let value): try Bluesky.AppBskyActorDefsLiveEventPreferences.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Reply.GetAccountPreferences {
    public enum Preferences: Hashable, Sendable, JSON.Coded {
        indirect case appBskyActorDefsAdultContentPref(Bluesky.AppBskyActorDefsAdultContentPref)
        indirect case appBskyActorDefsContentLabelPref(Bluesky.AppBskyActorDefsContentLabelPref)
        indirect case appBskyActorDefsSavedFeedsPref(Bluesky.AppBskyActorDefsSavedFeedsPref)
        indirect case appBskyActorDefsSavedFeedsPrefV2(Bluesky.AppBskyActorDefsSavedFeedsPrefV2)
        indirect case appBskyActorDefsPersonalDetailsPref(Bluesky.AppBskyActorDefsPersonalDetailsPref)
        indirect case appBskyActorDefsDeclaredAgePref(Bluesky.AppBskyActorDefsDeclaredAgePref)
        indirect case appBskyActorDefsFeedViewPref(Bluesky.AppBskyActorDefsFeedViewPref)
        indirect case appBskyActorDefsThreadViewPref(Bluesky.AppBskyActorDefsThreadViewPref)
        indirect case appBskyActorDefsInterestsPref(Bluesky.AppBskyActorDefsInterestsPref)
        indirect case appBskyActorDefsMutedWordsPref(Bluesky.AppBskyActorDefsMutedWordsPref)
        indirect case appBskyActorDefsHiddenPostsPref(Bluesky.AppBskyActorDefsHiddenPostsPref)
        indirect case appBskyActorDefsBskyAppStatePref(Bluesky.AppBskyActorDefsBskyAppStatePref)
        indirect case appBskyActorDefsLabelersPref(Bluesky.AppBskyActorDefsLabelersPref)
        indirect case appBskyActorDefsPostInteractionSettingsPref(Bluesky.AppBskyActorDefsPostInteractionSettingsPref)
        indirect case appBskyActorDefsVerificationPrefs(Bluesky.AppBskyActorDefsVerificationPrefs)
        indirect case appBskyActorDefsLiveEventPreferences(Bluesky.AppBskyActorDefsLiveEventPreferences)
        case other(JSON)
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Reply.GetRecords.Records {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#recordViewDetail") {
                    return .toolsOzoneModerationDefsRecordViewDetailMember(try Bluesky.ToolsOzoneModerationDefsRecordViewDetailMember.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#recordViewNotFound") {
                    return .toolsOzoneModerationDefsRecordViewNotFound(try Bluesky.ToolsOzoneModerationDefsRecordViewNotFound.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .toolsOzoneModerationDefsRecordViewDetailMember(let value): try Bluesky.ToolsOzoneModerationDefsRecordViewDetailMember.coder.json(value)
                case .toolsOzoneModerationDefsRecordViewNotFound(let value): try Bluesky.ToolsOzoneModerationDefsRecordViewNotFound.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Reply.GetRecords {
    public enum Records: Hashable, Sendable, JSON.Coded {
        indirect case toolsOzoneModerationDefsRecordViewDetailMember(Bluesky.ToolsOzoneModerationDefsRecordViewDetailMember)
        indirect case toolsOzoneModerationDefsRecordViewNotFound(Bluesky.ToolsOzoneModerationDefsRecordViewNotFound)
        case other(JSON)
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Reply.GetRepos.Repos {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#repoViewDetail") {
                    return .toolsOzoneModerationDefsRepoViewDetailMember(try Bluesky.ToolsOzoneModerationDefsRepoViewDetailMember.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#repoViewNotFound") {
                    return .toolsOzoneModerationDefsRepoViewNotFound(try Bluesky.ToolsOzoneModerationDefsRepoViewNotFound.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .toolsOzoneModerationDefsRepoViewDetailMember(let value): try Bluesky.ToolsOzoneModerationDefsRepoViewDetailMember.coder.json(value)
                case .toolsOzoneModerationDefsRepoViewNotFound(let value): try Bluesky.ToolsOzoneModerationDefsRepoViewNotFound.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Reply.GetRepos {
    public enum Repos: Hashable, Sendable, JSON.Coded {
        indirect case toolsOzoneModerationDefsRepoViewDetailMember(Bluesky.ToolsOzoneModerationDefsRepoViewDetailMember)
        indirect case toolsOzoneModerationDefsRepoViewNotFound(Bluesky.ToolsOzoneModerationDefsRepoViewNotFound)
        case other(JSON)
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request.ListScheduledActions.Statuses {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "executed": .executed
            case "cancelled": .cancelled
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .executed: "executed"
        case .cancelled: "cancelled"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request.ListScheduledActions {
    public enum Statuses: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case executed
        case cancelled
        case failed
        case other(String)
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request.QueryEventsQuery.SortDirection {
    public var description: String { rawValue }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request.QueryEventsQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request.QueryStatusesQuery.SortField {
    public var description: String { rawValue }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request.QueryStatusesQuery.SortDirection {
    public var description: String { rawValue }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request.QueryStatusesQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lastReviewedAt
        case lastReportedAt
        case priorityScore
        case reportedRecordsCount
        case takendownRecordsCount
    }
}

extension BlueskyContracts3.Tools.Ozone.Moderation.Request.QueryStatusesQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
