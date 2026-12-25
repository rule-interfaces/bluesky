import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Bluesky.API.Tools.Ozone {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Report: Report.Interface, Sendable {
        public protocol Interface {
            func assignModerator(_ request: Bluesky.API.Tools.Ozone.Report.Request.AssignModerator) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneReportDefsAssignmentView
            func closeReports(_ request: Bluesky.API.Tools.Ozone.Report.Request.CloseReports) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Report.Reply.CloseReports
            func createActivity(_ request: Bluesky.API.Tools.Ozone.Report.Request.CreateActivity) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Report.Reply.CreateActivity
            func getAssignments(_ query: Bluesky.API.Tools.Ozone.Report.Request.GetAssignmentsQuery) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Report.Reply.GetAssignments
            func getHistoricalStats(_ query: Bluesky.API.Tools.Ozone.Report.Request.GetHistoricalStatsQuery) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Report.Reply.GetHistoricalStats
            func getLatestReport() async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Report.Reply.GetLatestReport
            func getLiveStats(_ query: Bluesky.API.Tools.Ozone.Report.Request.GetLiveStatsQuery) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Report.Reply.GetLiveStats
            func getReport(_ query: Bluesky.API.Tools.Ozone.Report.Request.GetReportQuery) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneReportDefsReportView
            func getStatGroupDetails(_ query: Bluesky.API.Tools.Ozone.Report.Request.GetStatGroupDetailsQuery) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Report.Reply.GetStatGroupDetails
            func listActivities(_ query: Bluesky.API.Tools.Ozone.Report.Request.ListActivitiesQuery) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Report.Reply.ListActivities
            func queryActivities(_ query: Bluesky.API.Tools.Ozone.Report.Request.QueryActivitiesQuery) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Report.Reply.QueryActivities
            func queryModeratorActivity(
                _ query: Bluesky.API.Tools.Ozone.Report.Request.QueryModeratorActivityQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Report.Reply.QueryModeratorActivity
            func queryReports(_ query: Bluesky.API.Tools.Ozone.Report.Request.QueryReportsQuery) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Report.Reply.QueryReports
            func reassignQueue(_ request: Bluesky.API.Tools.Ozone.Report.Request.ReassignQueue) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Report.Reply.ReassignQueue
            func refreshStats(_ request: Bluesky.API.Tools.Ozone.Report.Request.RefreshStats) async throws(Bluesky.Failure) -> JSON
            func unassignModerator(_ request: Bluesky.API.Tools.Ozone.Report.Request.UnassignModerator) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneReportDefsAssignmentView
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report: HTTP.Interface {}

extension Bluesky.API.Tools.Ozone.Report.AssignModerator: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.report.assignModerator"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Report.Request.AssignModerator.self)
    }
}

extension Bluesky.API.Tools.Ozone.Report.CloseReports: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.report.closeReports"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Report.Request.CloseReports.self)
    }
}

extension Bluesky.API.Tools.Ozone.Report.CreateActivity: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.report.createActivity"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Report.Request.CreateActivity.self)
    }
}

extension Bluesky.API.Tools.Ozone.Report.GetAssignments: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.report.getAssignments"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Report.Request.GetAssignmentsQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Report.GetHistoricalStats: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.report.getHistoricalStats"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Report.Request.GetHistoricalStatsQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Report.GetLatestReport: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.report.getLatestReport"
    }
}

extension Bluesky.API.Tools.Ozone.Report.GetLiveStats: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.report.getLiveStats"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Report.Request.GetLiveStatsQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Report.GetReport: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.report.getReport"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Report.Request.GetReportQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Report.GetStatGroupDetails: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.report.getStatGroupDetails"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Report.Request.GetStatGroupDetailsQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Report.ListActivities: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.report.listActivities"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Report.Request.ListActivitiesQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Report.QueryActivities: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.report.queryActivities"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Report.Request.QueryActivitiesQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Report.QueryModeratorActivity: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.report.queryModeratorActivity"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Report.Request.QueryModeratorActivityQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Report.QueryReports: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.report.queryReports"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Report.Request.QueryReportsQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Report.ReassignQueue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.report.reassignQueue"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Report.Request.ReassignQueue.self)
    }
}

extension Bluesky.API.Tools.Ozone.Report.RefreshStats: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.report.refreshStats"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Report.Request.RefreshStats.self)
    }
}

extension Bluesky.API.Tools.Ozone.Report.UnassignModerator: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.report.unassignModerator"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Report.Request.UnassignModerator.self)
    }
}

extension Bluesky.API.Tools.Ozone.Report {
    public enum Request {}
}

extension Bluesky.API.Tools.Ozone.Report.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignModerator: Hashable, Sendable, JSON.Coded {
        @Named("reportId")
        public var reportId: Int64
        @Named("queueId")
        public var queueId: Int64?
        public var did: String?
        @Named("isPermanent")
        public var isPermanent: Bool?

        public init(reportId: Int64, queueId: Int64? = nil, did: String? = nil, isPermanent: Bool? = nil) {
            self.reportId = reportId
            self.queueId = queueId
            self.did = did
            self.isPermanent = isPermanent
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloseReports: Hashable, Sendable, JSON.Coded {
        public var subject: String
        @Named("includeAllOwned")
        public var includeAllOwned: Bool?
        @Named("reportId")
        public var reportId: Int64?
        @Named("reportTypes")
        public var reportTypes: [String]?
        @Named("excludedReportTypes")
        public var excludedReportTypes: [String]?
        @Named("actionEventId")
        public var actionEventId: Int64?
        @Named("internalNote")
        public var internalNote: String?
        @Named("isAutomated")
        public var isAutomated: Bool?
        public var meta: JSON?

        public init(
            subject: String,
            includeAllOwned: Bool? = nil,
            reportId: Int64? = nil,
            reportTypes: [String]? = nil,
            excludedReportTypes: [String]? = nil,
            actionEventId: Int64? = nil,
            internalNote: String? = nil,
            isAutomated: Bool? = nil,
            meta: JSON? = nil
        ) {
            self.subject = subject
            self.includeAllOwned = includeAllOwned
            self.reportId = reportId
            self.reportTypes = reportTypes
            self.excludedReportTypes = excludedReportTypes
            self.actionEventId = actionEventId
            self.internalNote = internalNote
            self.isAutomated = isAutomated
            self.meta = meta
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateActivity: Hashable, Sendable, JSON.Coded {
        public var activity: Bluesky.API.Tools.Ozone.Report.Request.CreateActivity.Activity
        @Named("reportId")
        public var reportId: Int64?
        @Named("eventId")
        public var eventId: Int64?
        @Named("internalNote")
        public var internalNote: String?
        @Named("publicNote")
        public var publicNote: String?
        @Named("isAutomated")
        public var isAutomated: Bool?
        public var meta: JSON?

        public init(
            activity: Bluesky.API.Tools.Ozone.Report.Request.CreateActivity.Activity,
            reportId: Int64? = nil,
            eventId: Int64? = nil,
            internalNote: String? = nil,
            publicNote: String? = nil,
            isAutomated: Bool? = nil,
            meta: JSON? = nil
        ) {
            self.activity = activity
            self.reportId = reportId
            self.eventId = eventId
            self.internalNote = internalNote
            self.publicNote = publicNote
            self.isAutomated = isAutomated
            self.meta = meta
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAssignmentsQuery: Hashable, Sendable, Form.Coded {
        @Named("onlyActive")
        public var onlyActive: Bool?
        @Named("reportIds")
        public var reportIds: [Int64]?
        public var dids: [String]?
        public var limit: Int64?
        public var cursor: String?

        public init(onlyActive: Bool? = nil, reportIds: [Int64]? = nil, dids: [String]? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.onlyActive = onlyActive
            self.reportIds = reportIds
            self.dids = dids
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetHistoricalStatsQuery: Hashable, Sendable, Form.Coded {
        @Named("queueId")
        public var queueId: Int64?
        @Named("moderatorDid")
        public var moderatorDid: String?
        @Named("reportTypes")
        public var reportTypes: [String]?
        @Named("startDate")
        public var startDate: String?
        @Named("endDate")
        public var endDate: String?
        public var limit: Int64?
        public var cursor: String?

        public init(queueId: Int64? = nil, moderatorDid: String? = nil, reportTypes: [String]? = nil, startDate: String? = nil, endDate: String? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.queueId = queueId
            self.moderatorDid = moderatorDid
            self.reportTypes = reportTypes
            self.startDate = startDate
            self.endDate = endDate
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetLiveStatsQuery: Hashable, Sendable, Form.Coded {
        @Named("queueId")
        public var queueId: Int64?
        @Named("moderatorDid")
        public var moderatorDid: String?
        @Named("reportTypes")
        public var reportTypes: [String]?

        public init(queueId: Int64? = nil, moderatorDid: String? = nil, reportTypes: [String]? = nil) {
            self.queueId = queueId
            self.moderatorDid = moderatorDid
            self.reportTypes = reportTypes
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetReportQuery: Hashable, Sendable, Form.Coded {
        public var id: Int64

        public init(id: Int64) {
            self.id = id
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetStatGroupDetailsQuery: Hashable, Sendable, Form.Coded {
        @Named("queueId")
        public var queueId: Int64?
        @Named("moderatorDid")
        public var moderatorDid: String?
        @Named("reportTypes")
        public var reportTypes: [String]?
        @Named("startDate")
        public var startDate: String?
        @Named("endDate")
        public var endDate: String?

        public init(queueId: Int64? = nil, moderatorDid: String? = nil, reportTypes: [String]? = nil, startDate: String? = nil, endDate: String? = nil) {
            self.queueId = queueId
            self.moderatorDid = moderatorDid
            self.reportTypes = reportTypes
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListActivitiesQuery: Hashable, Sendable, Form.Coded {
        @Named("reportId")
        public var reportId: Int64
        public var limit: Int64?
        public var cursor: String?

        public init(reportId: Int64, limit: Int64? = nil, cursor: String? = nil) {
            self.reportId = reportId
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct QueryActivitiesQuery: Hashable, Sendable, Form.Coded {
        @Named("activityTypes")
        public var activityTypes: [String]?
        @Named("createdAfter")
        public var createdAfter: String?
        @Named("createdBefore")
        public var createdBefore: String?
        @Named("sortDirection")
        public var sortDirection: Bluesky.API.Tools.Ozone.Report.Request.QueryActivitiesQuery.SortDirection?
        public var limit: Int64?
        public var cursor: String?

        public init(
            activityTypes: [String]? = nil,
            createdAfter: String? = nil,
            createdBefore: String? = nil,
            sortDirection: Bluesky.API.Tools.Ozone.Report.Request.QueryActivitiesQuery.SortDirection? = nil,
            limit: Int64? = nil,
            cursor: String? = nil
        ) {
            self.activityTypes = activityTypes
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.sortDirection = sortDirection
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct QueryModeratorActivityQuery: Hashable, Sendable, Form.Coded {
        public var moderator: String
        @Named("createdAfter")
        public var createdAfter: String
        @Named("createdBefore")
        public var createdBefore: String
        public var types: [String]?
        public var limit: Int64?
        public var cursor: String?

        public init(moderator: String, createdAfter: String, createdBefore: String, types: [String]? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.moderator = moderator
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.types = types
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct QueryReportsQuery: Hashable, Sendable, Form.Coded {
        public var status: String
        @Named("queueId")
        public var queueId: Int64?
        @Named("reportTypes")
        public var reportTypes: [String]?
        public var subject: String?
        public var did: String?
        @Named("subjectType")
        public var subjectType: String?
        public var collections: [String]?
        @Named("reportedAfter")
        public var reportedAfter: String?
        @Named("reportedBefore")
        public var reportedBefore: String?
        @Named("isMuted")
        public var isMuted: Bool?
        @Named("assignedTo")
        public var assignedTo: String?
        @Named("sortField")
        public var sortField: Bluesky.API.Tools.Ozone.Report.Request.QueryReportsQuery.SortField?
        @Named("sortDirection")
        public var sortDirection: Bluesky.API.Tools.Ozone.Report.Request.QueryReportsQuery.SortDirection?
        public var limit: Int64?
        public var cursor: String?

        public init(
            status: String,
            queueId: Int64? = nil,
            reportTypes: [String]? = nil,
            subject: String? = nil,
            did: String? = nil,
            subjectType: String? = nil,
            collections: [String]? = nil,
            reportedAfter: String? = nil,
            reportedBefore: String? = nil,
            isMuted: Bool? = nil,
            assignedTo: String? = nil,
            sortField: Bluesky.API.Tools.Ozone.Report.Request.QueryReportsQuery.SortField? = nil,
            sortDirection: Bluesky.API.Tools.Ozone.Report.Request.QueryReportsQuery.SortDirection? = nil,
            limit: Int64? = nil,
            cursor: String? = nil
        ) {
            self.status = status
            self.queueId = queueId
            self.reportTypes = reportTypes
            self.subject = subject
            self.did = did
            self.subjectType = subjectType
            self.collections = collections
            self.reportedAfter = reportedAfter
            self.reportedBefore = reportedBefore
            self.isMuted = isMuted
            self.assignedTo = assignedTo
            self.sortField = sortField
            self.sortDirection = sortDirection
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReassignQueue: Hashable, Sendable, JSON.Coded {
        @Named("reportId")
        public var reportId: Int64
        @Named("queueId")
        public var queueId: Int64
        public var comment: String?

        public init(reportId: Int64, queueId: Int64, comment: String? = nil) {
            self.reportId = reportId
            self.queueId = queueId
            self.comment = comment
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefreshStats: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: String
        @Named("endDate")
        public var endDate: String
        @Named("queueIds")
        public var queueIds: [Int64]?

        public init(startDate: String, endDate: String, queueIds: [Int64]? = nil) {
            self.startDate = startDate
            self.endDate = endDate
            self.queueIds = queueIds
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnassignModerator: Hashable, Sendable, JSON.Coded {
        @Named("reportId")
        public var reportId: Int64

        public init(reportId: Int64) {
            self.reportId = reportId
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report {
    public enum Reply {}
}

extension Bluesky.API.Tools.Ozone.Report.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloseReports: Hashable, Sendable, JSON.Coded {
        @Named("closedCount")
        public var closedCount: Int64
        @Named("reportIds")
        public var reportIds: [Int64]

        public init(closedCount: Int64, reportIds: [Int64]) {
            self.closedCount = closedCount
            self.reportIds = reportIds
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateActivity: Hashable, Sendable, JSON.Coded {
        public var activity: Bluesky.ToolsOzoneReportDefsReportActivityView

        public init(activity: Bluesky.ToolsOzoneReportDefsReportActivityView) {
            self.activity = activity
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAssignments: Hashable, Sendable, JSON.Coded {
        public var assignments: [Bluesky.ToolsOzoneReportDefsAssignmentView]
        public var cursor: String?

        public init(assignments: [Bluesky.ToolsOzoneReportDefsAssignmentView], cursor: String? = nil) {
            self.assignments = assignments
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetHistoricalStats: Hashable, Sendable, JSON.Coded {
        public var stats: [Bluesky.ToolsOzoneReportDefsHistoricalStats]
        public var cursor: String?

        public init(stats: [Bluesky.ToolsOzoneReportDefsHistoricalStats], cursor: String? = nil) {
            self.stats = stats
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLatestReport: Hashable, Sendable, JSON.Coded {
        public var report: Bluesky.ToolsOzoneReportDefsReportView

        public init(report: Bluesky.ToolsOzoneReportDefsReportView) {
            self.report = report
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLiveStats: Hashable, Sendable, JSON.Coded {
        public var stats: Bluesky.ToolsOzoneReportDefsLiveStats

        public init(stats: Bluesky.ToolsOzoneReportDefsLiveStats) {
            self.stats = stats
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetStatGroupDetails: Hashable, Sendable, JSON.Coded {
        @Named("computedAt")
        public var computedAt: String
        @Named("startDate")
        public var startDate: String
        @Named("endDate")
        public var endDate: String
        @Named("reportTypeBreakdown")
        public var reportTypeBreakdown: Bluesky.ToolsOzoneReportGetStatGroupDetailsReportTypeBreakdown

        public init(computedAt: String, startDate: String, endDate: String, reportTypeBreakdown: Bluesky.ToolsOzoneReportGetStatGroupDetailsReportTypeBreakdown) {
            self.computedAt = computedAt
            self.startDate = startDate
            self.endDate = endDate
            self.reportTypeBreakdown = reportTypeBreakdown
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListActivities: Hashable, Sendable, JSON.Coded {
        public var activities: [Bluesky.ToolsOzoneReportDefsReportActivityView]
        public var cursor: String?

        public init(activities: [Bluesky.ToolsOzoneReportDefsReportActivityView], cursor: String? = nil) {
            self.activities = activities
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryActivities: Hashable, Sendable, JSON.Coded {
        public var activities: [Bluesky.ToolsOzoneReportDefsReportActivityView]
        public var cursor: String?

        public init(activities: [Bluesky.ToolsOzoneReportDefsReportActivityView], cursor: String? = nil) {
            self.activities = activities
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryModeratorActivity: Hashable, Sendable, JSON.Coded {
        public var rows: [Bluesky.ToolsOzoneReportQueryModeratorActivityActivityRow]
        public var cursor: String?

        public init(rows: [Bluesky.ToolsOzoneReportQueryModeratorActivityActivityRow], cursor: String? = nil) {
            self.rows = rows
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryReports: Hashable, Sendable, JSON.Coded {
        public var reports: [Bluesky.ToolsOzoneReportDefsReportView]
        public var cursor: String?

        public init(reports: [Bluesky.ToolsOzoneReportDefsReportView], cursor: String? = nil) {
            self.reports = reports
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReassignQueue: Hashable, Sendable, JSON.Coded {
        public var report: Bluesky.ToolsOzoneReportDefsReportView

        public init(report: Bluesky.ToolsOzoneReportDefsReportView) {
            self.report = report
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Request.CreateActivity {
    public enum Activity: Hashable, Sendable, JSON.Coded {
        indirect case toolsOzoneReportDefsQueueActivity(Bluesky.ToolsOzoneReportDefsQueueActivity)
        indirect case toolsOzoneReportDefsAssignmentActivity(Bluesky.ToolsOzoneReportDefsAssignmentActivity)
        indirect case toolsOzoneReportDefsEscalationActivity(Bluesky.ToolsOzoneReportDefsEscalationActivity)
        indirect case toolsOzoneReportDefsCloseActivity(Bluesky.ToolsOzoneReportDefsCloseActivity)
        indirect case toolsOzoneReportDefsReopenActivity(Bluesky.ToolsOzoneReportDefsReopenActivity)
        indirect case toolsOzoneReportDefsNoteActivity(Bluesky.ToolsOzoneReportDefsNoteActivity)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("tools.ozone.report.defs#queueActivity") {
                        return .toolsOzoneReportDefsQueueActivity(try Bluesky.ToolsOzoneReportDefsQueueActivity.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.report.defs#assignmentActivity") {
                        return .toolsOzoneReportDefsAssignmentActivity(try Bluesky.ToolsOzoneReportDefsAssignmentActivity.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.report.defs#escalationActivity") {
                        return .toolsOzoneReportDefsEscalationActivity(try Bluesky.ToolsOzoneReportDefsEscalationActivity.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.report.defs#closeActivity") {
                        return .toolsOzoneReportDefsCloseActivity(try Bluesky.ToolsOzoneReportDefsCloseActivity.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.report.defs#reopenActivity") {
                        return .toolsOzoneReportDefsReopenActivity(try Bluesky.ToolsOzoneReportDefsReopenActivity.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.report.defs#noteActivity") {
                        return .toolsOzoneReportDefsNoteActivity(try Bluesky.ToolsOzoneReportDefsNoteActivity.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .toolsOzoneReportDefsQueueActivity(let value): try Bluesky.ToolsOzoneReportDefsQueueActivity.coder.json(value)
                    case .toolsOzoneReportDefsAssignmentActivity(let value): try Bluesky.ToolsOzoneReportDefsAssignmentActivity.coder.json(value)
                    case .toolsOzoneReportDefsEscalationActivity(let value): try Bluesky.ToolsOzoneReportDefsEscalationActivity.coder.json(value)
                    case .toolsOzoneReportDefsCloseActivity(let value): try Bluesky.ToolsOzoneReportDefsCloseActivity.coder.json(value)
                    case .toolsOzoneReportDefsReopenActivity(let value): try Bluesky.ToolsOzoneReportDefsReopenActivity.coder.json(value)
                    case .toolsOzoneReportDefsNoteActivity(let value): try Bluesky.ToolsOzoneReportDefsNoteActivity.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Bluesky.API.Tools.Ozone.Report.Request.QueryActivitiesQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}

extension Bluesky.API.Tools.Ozone.Report.Request.QueryReportsQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded {
        case createdAt
        case updatedAt
    }
}

extension Bluesky.API.Tools.Ozone.Report.Request.QueryReportsQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}
