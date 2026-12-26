public import Bluesky
public import Bluesky_API_Contracts_3
public import Bluesky_AT_Protocol
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import W3C_DID

extension Bluesky.Path.Tools.Ozone {
    public struct Moderation: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Tools.Ozone {
    public var moderation: Bluesky.Path.Tools.Ozone.Moderation { .init(contract: contract) }
}

extension Bluesky.Path.Tools.Ozone.Moderation {
    public func cancelScheduledActions(
        subjects: [Coder::Coder.Text<W3C.DID>],
        comment: String? = nil
    ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneModerationCancelScheduledActionsCancellationResults {
        try await self.contract.tools.ozone.moderation.cancelScheduledActions(BlueskyContracts3.Tools.Ozone.Moderation.Request.CancelScheduledActions(subjects: subjects, comment: comment))
    }

    public func emitEvent(
        event: BlueskyContracts3.Tools.Ozone.Moderation.Request.EmitEvent.Event,
        subject: BlueskyContracts3.Tools.Ozone.Moderation.Request.EmitEvent.Subject,
        createdBy: Coder::Coder.Text<W3C.DID>,
        subjectBlobCids: [Coder::Coder.Text<Bluesky.ATProtocol.CID>]? = nil,
        modTool: Bluesky.ToolsOzoneModerationDefsModTool? = nil,
        externalId: String? = nil,
        reportAction: Bluesky.ToolsOzoneModerationEmitEventReportAction? = nil
    ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneModerationDefsModEventView {
        try await self.contract.tools.ozone.moderation.emitEvent(
            BlueskyContracts3.Tools.Ozone.Moderation.Request.EmitEvent(
                event: event,
                subject: subject,
                createdBy: createdBy,
                subjectBlobCids: subjectBlobCids,
                modTool: modTool,
                externalId: externalId,
                reportAction: reportAction
            )
        )
    }

    public func emitEvents(
        event: BlueskyContracts3.Tools.Ozone.Moderation.Request.EmitEvents.Event,
        subjects: [Bluesky.ToolsOzoneModerationEmitEventsSubjectEntry],
        createdBy: Coder::Coder.Text<W3C.DID>,
        modTool: Bluesky.ToolsOzoneModerationDefsModTool? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Moderation.Reply.EmitEvents {
        try await self.contract.tools.ozone.moderation.emitEvents(BlueskyContracts3.Tools.Ozone.Moderation.Request.EmitEvents(event: event, subjects: subjects, createdBy: createdBy, modTool: modTool))
    }

    public func getAccountPreferences(did: Coder::Coder.Text<W3C.DID>) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Moderation.Reply.GetAccountPreferences {
        try await self.contract.tools.ozone.moderation.getAccountPreferences(BlueskyContracts3.Tools.Ozone.Moderation.Request.GetAccountPreferencesQuery(did: did))
    }

    public func getAccountTimeline(did: Coder::Coder.Text<W3C.DID>) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Moderation.Reply.GetAccountTimeline {
        try await self.contract.tools.ozone.moderation.getAccountTimeline(BlueskyContracts3.Tools.Ozone.Moderation.Request.GetAccountTimelineQuery(did: did))
    }

    public func getEvent(id: Int64) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneModerationDefsModEventViewDetail {
        try await self.contract.tools.ozone.moderation.getEvent(BlueskyContracts3.Tools.Ozone.Moderation.Request.GetEventQuery(id: id))
    }

    public func getRecord(
        uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
        cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil
    ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneModerationDefsRecordViewDetail {
        try await self.contract.tools.ozone.moderation.getRecord(BlueskyContracts3.Tools.Ozone.Moderation.Request.GetRecordQuery(uri: uri, cid: cid))
    }

    public func getRecords(uris: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Moderation.Reply.GetRecords {
        try await self.contract.tools.ozone.moderation.getRecords(BlueskyContracts3.Tools.Ozone.Moderation.Request.GetRecordsQuery(uris: uris))
    }

    public func getRepo(did: Coder::Coder.Text<W3C.DID>) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneModerationDefsRepoViewDetail {
        try await self.contract.tools.ozone.moderation.getRepo(BlueskyContracts3.Tools.Ozone.Moderation.Request.GetRepoQuery(did: did))
    }

    public func getReporterStats(dids: [Coder::Coder.Text<W3C.DID>]) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Moderation.Reply.GetReporterStats {
        try await self.contract.tools.ozone.moderation.getReporterStats(BlueskyContracts3.Tools.Ozone.Moderation.Request.GetReporterStatsQuery(dids: dids))
    }

    public func getRepos(dids: [Coder::Coder.Text<W3C.DID>]) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Moderation.Reply.GetRepos {
        try await self.contract.tools.ozone.moderation.getRepos(BlueskyContracts3.Tools.Ozone.Moderation.Request.GetReposQuery(dids: dids))
    }

    public func getSubjects(subjects: [String]) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Moderation.Reply.GetSubjects {
        try await self.contract.tools.ozone.moderation.getSubjects(BlueskyContracts3.Tools.Ozone.Moderation.Request.GetSubjectsQuery(subjects: subjects))
    }

    public func listScheduledActions(
        statuses: [BlueskyContracts3.Tools.Ozone.Moderation.Request.ListScheduledActions.Statuses],
        startsAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endsBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        subjects: [Coder::Coder.Text<W3C.DID>]? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Moderation.Reply.ListScheduledActions {
        try await self.contract.tools.ozone.moderation.listScheduledActions(
            BlueskyContracts3.Tools.Ozone.Moderation.Request.ListScheduledActions(
                statuses: statuses,
                startsAfter: startsAfter,
                endsBefore: endsBefore,
                subjects: subjects,
                limit: limit,
                cursor: cursor
            )
        )
    }

    public func queryEvents(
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
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Moderation.Reply.QueryEvents {
        try await self.contract.tools.ozone.moderation.queryEvents(
            BlueskyContracts3.Tools.Ozone.Moderation.Request.QueryEventsQuery(
                types: types,
                createdBy: createdBy,
                sortDirection: sortDirection,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                subject: subject,
                collections: collections,
                subjectType: subjectType,
                includeAllUserRecords: includeAllUserRecords,
                limit: limit,
                hasComment: hasComment,
                comment: comment,
                addedLabels: addedLabels,
                removedLabels: removedLabels,
                addedTags: addedTags,
                removedTags: removedTags,
                reportTypes: reportTypes,
                policies: policies,
                modTool: modTool,
                batchId: batchId,
                ageAssuranceState: ageAssuranceState,
                withStrike: withStrike,
                cursor: cursor
            )
        )
    }

    public func queryStatuses(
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
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Moderation.Reply.QueryStatuses {
        try await self.contract.tools.ozone.moderation.queryStatuses(
            BlueskyContracts3.Tools.Ozone.Moderation.Request.QueryStatusesQuery(
                queueCount: queueCount,
                queueIndex: queueIndex,
                queueSeed: queueSeed,
                includeAllUserRecords: includeAllUserRecords,
                subject: subject,
                comment: comment,
                reportedAfter: reportedAfter,
                reportedBefore: reportedBefore,
                reviewedAfter: reviewedAfter,
                hostingDeletedAfter: hostingDeletedAfter,
                hostingDeletedBefore: hostingDeletedBefore,
                hostingUpdatedAfter: hostingUpdatedAfter,
                hostingUpdatedBefore: hostingUpdatedBefore,
                hostingStatuses: hostingStatuses,
                reviewedBefore: reviewedBefore,
                includeMuted: includeMuted,
                onlyMuted: onlyMuted,
                reviewState: reviewState,
                ignoreSubjects: ignoreSubjects,
                lastReviewedBy: lastReviewedBy,
                sortField: sortField,
                sortDirection: sortDirection,
                takendown: takendown,
                appealed: appealed,
                limit: limit,
                tags: tags,
                excludeTags: excludeTags,
                cursor: cursor,
                collections: collections,
                subjectType: subjectType,
                minPriorityScore: minPriorityScore,
                minStrikeCount: minStrikeCount,
                ageAssuranceState: ageAssuranceState
            )
        )
    }

    public func scheduleAction(
        action: Bluesky.ToolsOzoneModerationScheduleActionTakedown,
        subjects: [Coder::Coder.Text<W3C.DID>],
        createdBy: Coder::Coder.Text<W3C.DID>,
        scheduling: Bluesky.ToolsOzoneModerationScheduleActionSchedulingConfig,
        modTool: Bluesky.ToolsOzoneModerationDefsModTool? = nil
    ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneModerationScheduleActionScheduledActionResults {
        try await self.contract.tools.ozone.moderation.scheduleAction(
            BlueskyContracts3.Tools.Ozone.Moderation.Request.ScheduleAction(action: action, subjects: subjects, createdBy: createdBy, scheduling: scheduling, modTool: modTool)
        )
    }

    public func searchRepos(
        term: String? = nil,
        q: String? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Moderation.Reply.SearchRepos {
        try await self.contract.tools.ozone.moderation.searchRepos(BlueskyContracts3.Tools.Ozone.Moderation.Request.SearchReposQuery(term: term, q: q, limit: limit, cursor: cursor))
    }
}
