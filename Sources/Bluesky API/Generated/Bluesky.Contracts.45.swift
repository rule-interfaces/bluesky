public import Bluesky
public import Bluesky_API_Contracts_3
public import Bluesky_AT_Protocol
public import Bluesky_Types
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
public import W3C_DID

extension Bluesky.Path.Tools.Ozone {
    public struct Report: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Tools.Ozone {
    public var report: Bluesky.Path.Tools.Ozone.Report { .init(contract: contract) }
}

extension Bluesky.Path.Tools.Ozone.Report {
    public func assignModerator(
        reportId: Int64,
        queueId: Int64? = nil,
        did: Coder::Coder.Text<W3C.DID>? = nil,
        isPermanent: Bool? = nil
    ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneReportDefsAssignmentView {
        try await self.contract.tools.ozone.report.assignModerator(
            BlueskyContracts3.Tools.Ozone.Report.Request.AssignModerator(reportId: reportId, queueId: queueId, did: did, isPermanent: isPermanent)
        )
    }

    public func closeReports(
        subject: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        includeAllOwned: Bool? = nil,
        reportId: Int64? = nil,
        reportTypes: [String]? = nil,
        excludedReportTypes: [String]? = nil,
        actionEventId: Int64? = nil,
        internalNote: String? = nil,
        isAutomated: Bool? = nil,
        meta: JSON? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Report.Reply.CloseReports {
        try await self.contract.tools.ozone.report.closeReports(
            BlueskyContracts3.Tools.Ozone.Report.Request.CloseReports(
                subject: subject,
                includeAllOwned: includeAllOwned,
                reportId: reportId,
                reportTypes: reportTypes,
                excludedReportTypes: excludedReportTypes,
                actionEventId: actionEventId,
                internalNote: internalNote,
                isAutomated: isAutomated,
                meta: meta
            )
        )
    }

    public func createActivity(
        activity: BlueskyContracts3.Tools.Ozone.Report.Request.CreateActivity.Activity,
        reportId: Int64? = nil,
        eventId: Int64? = nil,
        internalNote: String? = nil,
        publicNote: String? = nil,
        isAutomated: Bool? = nil,
        meta: JSON? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Report.Reply.CreateActivity {
        try await self.contract.tools.ozone.report.createActivity(
            BlueskyContracts3.Tools.Ozone.Report.Request.CreateActivity(
                activity: activity,
                reportId: reportId,
                eventId: eventId,
                internalNote: internalNote,
                publicNote: publicNote,
                isAutomated: isAutomated,
                meta: meta
            )
        )
    }

    public func getAssignments(
        onlyActive: Bool? = nil,
        reportIds: [Int64]? = nil,
        dids: [Coder::Coder.Text<W3C.DID>]? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Report.Reply.GetAssignments {
        try await self.contract.tools.ozone.report.getAssignments(
            BlueskyContracts3.Tools.Ozone.Report.Request.GetAssignmentsQuery(onlyActive: onlyActive, reportIds: reportIds, dids: dids, limit: limit, cursor: cursor)
        )
    }

    public func getHistoricalStats(
        queueId: Int64? = nil,
        moderatorDid: Coder::Coder.Text<W3C.DID>? = nil,
        reportTypes: [String]? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Report.Reply.GetHistoricalStats {
        try await self.contract.tools.ozone.report.getHistoricalStats(
            BlueskyContracts3.Tools.Ozone.Report.Request.GetHistoricalStatsQuery(
                queueId: queueId,
                moderatorDid: moderatorDid,
                reportTypes: reportTypes,
                startDate: startDate,
                endDate: endDate,
                limit: limit,
                cursor: cursor
            )
        )
    }

    public func getLatestReport() async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Report.Reply.GetLatestReport { try await self.contract.tools.ozone.report.getLatestReport() }

    public func getLiveStats(
        queueId: Int64? = nil,
        moderatorDid: Coder::Coder.Text<W3C.DID>? = nil,
        reportTypes: [String]? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Report.Reply.GetLiveStats {
        try await self.contract.tools.ozone.report.getLiveStats(BlueskyContracts3.Tools.Ozone.Report.Request.GetLiveStatsQuery(queueId: queueId, moderatorDid: moderatorDid, reportTypes: reportTypes))
    }

    public func getReport(id: Int64) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneReportDefsReportView {
        try await self.contract.tools.ozone.report.getReport(BlueskyContracts3.Tools.Ozone.Report.Request.GetReportQuery(id: id))
    }

    public func getStatGroupDetails(
        queueId: Int64? = nil,
        moderatorDid: Coder::Coder.Text<W3C.DID>? = nil,
        reportTypes: [String]? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Report.Reply.GetStatGroupDetails {
        try await self.contract.tools.ozone.report.getStatGroupDetails(
            BlueskyContracts3.Tools.Ozone.Report.Request.GetStatGroupDetailsQuery(queueId: queueId, moderatorDid: moderatorDid, reportTypes: reportTypes, startDate: startDate, endDate: endDate)
        )
    }

    public func listActivities(reportId: Int64, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Report.Reply.ListActivities {
        try await self.contract.tools.ozone.report.listActivities(BlueskyContracts3.Tools.Ozone.Report.Request.ListActivitiesQuery(reportId: reportId, limit: limit, cursor: cursor))
    }

    public func queryActivities(
        activityTypes: [String]? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sortDirection: BlueskyContracts3.Tools.Ozone.Report.Request.QueryActivitiesQuery.SortDirection? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Report.Reply.QueryActivities {
        try await self.contract.tools.ozone.report.queryActivities(
            BlueskyContracts3.Tools.Ozone.Report.Request.QueryActivitiesQuery(
                activityTypes: activityTypes,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                sortDirection: sortDirection,
                limit: limit,
                cursor: cursor
            )
        )
    }

    public func queryModeratorActivity(
        moderator: Coder::Coder.Text<W3C.DID>,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        types: [String]? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Report.Reply.QueryModeratorActivity {
        try await self.contract.tools.ozone.report.queryModeratorActivity(
            BlueskyContracts3.Tools.Ozone.Report.Request.QueryModeratorActivityQuery(
                moderator: moderator,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                types: types,
                limit: limit,
                cursor: cursor
            )
        )
    }

    public func queryReports(
        status: String,
        queueId: Int64? = nil,
        reportTypes: [String]? = nil,
        subject: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        did: Coder::Coder.Text<W3C.DID>? = nil,
        subjectType: String? = nil,
        collections: [Coder::Coder.Text<Bluesky.ATProtocol.NSID>]? = nil,
        reportedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        reportedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        isMuted: Bool? = nil,
        assignedTo: Coder::Coder.Text<W3C.DID>? = nil,
        sortField: BlueskyContracts3.Tools.Ozone.Report.Request.QueryReportsQuery.SortField? = nil,
        sortDirection: BlueskyContracts3.Tools.Ozone.Report.Request.QueryReportsQuery.SortDirection? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Report.Reply.QueryReports {
        try await self.contract.tools.ozone.report.queryReports(
            BlueskyContracts3.Tools.Ozone.Report.Request.QueryReportsQuery(
                status: status,
                queueId: queueId,
                reportTypes: reportTypes,
                subject: subject,
                did: did,
                subjectType: subjectType,
                collections: collections,
                reportedAfter: reportedAfter,
                reportedBefore: reportedBefore,
                isMuted: isMuted,
                assignedTo: assignedTo,
                sortField: sortField,
                sortDirection: sortDirection,
                limit: limit,
                cursor: cursor
            )
        )
    }

    public func reassignQueue(reportId: Int64, queueId: Int64, comment: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Report.Reply.ReassignQueue {
        try await self.contract.tools.ozone.report.reassignQueue(BlueskyContracts3.Tools.Ozone.Report.Request.ReassignQueue(reportId: reportId, queueId: queueId, comment: comment))
    }

    public func refreshStats(startDate: String, endDate: String, queueIds: [Int64]? = nil) async throws(Bluesky.Failure) -> JSON {
        try await self.contract.tools.ozone.report.refreshStats(BlueskyContracts3.Tools.Ozone.Report.Request.RefreshStats(startDate: startDate, endDate: endDate, queueIds: queueIds))
    }

    public func unassignModerator(reportId: Int64) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneReportDefsAssignmentView {
        try await self.contract.tools.ozone.report.unassignModerator(BlueskyContracts3.Tools.Ozone.Report.Request.UnassignModerator(reportId: reportId))
    }
}
