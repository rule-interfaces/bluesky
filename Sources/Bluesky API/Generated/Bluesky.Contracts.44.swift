public import Bluesky
public import Bluesky_API_Contracts_3
public import Bluesky_AT_Protocol
public import Bluesky_Types
public import Coder
public import W3C_DID

extension Bluesky.Path.Tools.Ozone {
    public struct Queue: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Tools.Ozone {
    public var queue: Bluesky.Path.Tools.Ozone.Queue { .init(contract: contract) }
}

extension Bluesky.Path.Tools.Ozone.Queue {
    public func assignModerator(queueId: Int64, did: String) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneQueueDefsAssignmentView {
        try await self.contract.tools.ozone.queue.assignModerator(BlueskyContracts3.Tools.Ozone.Queue.Request.AssignModerator(queueId: queueId, did: did))
    }

    public func createQueue(
        name: String,
        subjectTypes: [BlueskyContracts3.Tools.Ozone.Queue.Request.CreateQueue.SubjectTypes]? = nil,
        collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>? = nil,
        reportTypes: [String]? = nil,
        reporterTags: [String]? = nil,
        accountTags: [String]? = nil,
        description: String? = nil,
        recommendedPolicies: [String]? = nil,
        recommendedLabels: [String]? = nil,
        strictAccess: Bool? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Queue.Reply.CreateQueue {
        try await self.contract.tools.ozone.queue.createQueue(
            BlueskyContracts3.Tools.Ozone.Queue.Request.CreateQueue(
                name: name,
                subjectTypes: subjectTypes,
                collection: collection,
                reportTypes: reportTypes,
                reporterTags: reporterTags,
                accountTags: accountTags,
                description: description,
                recommendedPolicies: recommendedPolicies,
                recommendedLabels: recommendedLabels,
                strictAccess: strictAccess
            )
        )
    }

    public func deleteQueue(queueId: Int64, migrateToQueueId: Int64? = nil) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Queue.Reply.DeleteQueue {
        try await self.contract.tools.ozone.queue.deleteQueue(BlueskyContracts3.Tools.Ozone.Queue.Request.DeleteQueue(queueId: queueId, migrateToQueueId: migrateToQueueId))
    }

    public func getAssignments(
        onlyActive: Bool? = nil,
        queueIds: [Int64]? = nil,
        dids: [Coder::Coder.Text<W3C.DID>]? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Queue.Reply.GetAssignments {
        try await self.contract.tools.ozone.queue.getAssignments(
            BlueskyContracts3.Tools.Ozone.Queue.Request.GetAssignmentsQuery(onlyActive: onlyActive, queueIds: queueIds, dids: dids, limit: limit, cursor: cursor)
        )
    }

    public func listQueues(
        enabled: Bool? = nil,
        subjectType: String? = nil,
        collection: String? = nil,
        reportTypes: [String]? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Queue.Reply.ListQueues {
        try await self.contract.tools.ozone.queue.listQueues(
            BlueskyContracts3.Tools.Ozone.Queue.Request.ListQueuesQuery(enabled: enabled, subjectType: subjectType, collection: collection, reportTypes: reportTypes, limit: limit, cursor: cursor)
        )
    }

    public func routeReports(startReportId: Int64, endReportId: Int64) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Queue.Reply.RouteReports {
        try await self.contract.tools.ozone.queue.routeReports(BlueskyContracts3.Tools.Ozone.Queue.Request.RouteReports(startReportId: startReportId, endReportId: endReportId))
    }

    public func unassignModerator(queueId: Int64, did: Coder::Coder.Text<W3C.DID>) async throws(Bluesky.Failure) {
        try await self.contract.tools.ozone.queue.unassignModerator(BlueskyContracts3.Tools.Ozone.Queue.Request.UnassignModerator(queueId: queueId, did: did))
    }

    public func updateQueue(
        queueId: Int64,
        name: String? = nil,
        enabled: Bool? = nil,
        description: String? = nil,
        recommendedPolicies: [String]? = nil,
        recommendedLabels: [String]? = nil,
        strictAccess: Bool? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Queue.Reply.UpdateQueue {
        try await self.contract.tools.ozone.queue.updateQueue(
            BlueskyContracts3.Tools.Ozone.Queue.Request.UpdateQueue(
                queueId: queueId,
                name: name,
                enabled: enabled,
                description: description,
                recommendedPolicies: recommendedPolicies,
                recommendedLabels: recommendedLabels,
                strictAccess: strictAccess
            )
        )
    }
}
