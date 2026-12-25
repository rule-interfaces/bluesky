public import JSON

extension Bluesky.Path {
    public struct Tools: Sendable {
        let contract: Bluesky.API
        public var ozone: Bluesky.Path.Tools.Ozone { .init(contract: contract) }

        public struct Ozone: Sendable {
            let contract: Bluesky.API
            public var communication: Bluesky.Path.Tools.Ozone.Communication { .init(contract: contract) }
            public var hosting: Bluesky.Path.Tools.Ozone.Hosting { .init(contract: contract) }
            public var inbox: Bluesky.Path.Tools.Ozone.Inbox { .init(contract: contract) }
            public var moderation: Bluesky.Path.Tools.Ozone.Moderation { .init(contract: contract) }
            public var queue: Bluesky.Path.Tools.Ozone.Queue { .init(contract: contract) }
            public var report: Bluesky.Path.Tools.Ozone.Report { .init(contract: contract) }
            public var safelink: Bluesky.Path.Tools.Ozone.Safelink { .init(contract: contract) }
            public var server: Bluesky.Path.Tools.Ozone.Server { .init(contract: contract) }
            public var set: Bluesky.Path.Tools.Ozone.Set { .init(contract: contract) }
            public var setting: Bluesky.Path.Tools.Ozone.Setting { .init(contract: contract) }
            public var signature: Bluesky.Path.Tools.Ozone.Signature { .init(contract: contract) }
            public var team: Bluesky.Path.Tools.Ozone.Team { .init(contract: contract) }
            public var verification: Bluesky.Path.Tools.Ozone.Verification { .init(contract: contract) }

            public struct Communication: Sendable {
                let contract: Bluesky.API
                public func createTemplate(
                    name: String,
                    contentMarkdown: String,
                    subject: String,
                    lang: String? = nil,
                    createdBy: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneCommunicationDefsTemplateView {
                    try await self.contract.tools.ozone.communication.createTemplate(
                        Bluesky.API.Tools.Ozone.Communication.Request.CreateTemplate(name: name, contentMarkdown: contentMarkdown, subject: subject, lang: lang, createdBy: createdBy)
                    )
                }
                public func deleteTemplate(id: String) async throws(Bluesky.Failure) {
                    try await self.contract.tools.ozone.communication.deleteTemplate(Bluesky.API.Tools.Ozone.Communication.Request.DeleteTemplate(id: id))
                }
                public func listTemplates() async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Communication.Reply.ListTemplates {
                    try await self.contract.tools.ozone.communication.listTemplates()
                }
                public func updateTemplate(
                    id: String,
                    name: String? = nil,
                    lang: String? = nil,
                    contentMarkdown: String? = nil,
                    subject: String? = nil,
                    updatedBy: String? = nil,
                    disabled: Bool? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneCommunicationDefsTemplateView {
                    try await self.contract.tools.ozone.communication.updateTemplate(
                        Bluesky.API.Tools.Ozone.Communication.Request.UpdateTemplate(
                            id: id,
                            name: name,
                            lang: lang,
                            contentMarkdown: contentMarkdown,
                            subject: subject,
                            updatedBy: updatedBy,
                            disabled: disabled
                        )
                    )
                }
            }

            public struct Hosting: Sendable {
                let contract: Bluesky.API
                public func getAccountHistory(
                    did: String,
                    events: [String]? = nil,
                    cursor: String? = nil,
                    limit: Int64? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Hosting.Reply.GetAccountHistory {
                    try await self.contract.tools.ozone.hosting.getAccountHistory(
                        Bluesky.API.Tools.Ozone.Hosting.Request.GetAccountHistoryQuery(did: did, events: events, cursor: cursor, limit: limit)
                    )
                }
            }

            public struct Inbox: Sendable {
                let contract: Bluesky.API
                public func ackPushNotifications(items: [Bluesky.ToolsOzoneInboxAckPushNotificationsItem]) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Inbox.Reply.AckPushNotifications {
                    try await self.contract.tools.ozone.inbox.ackPushNotifications(Bluesky.API.Tools.Ozone.Inbox.Request.AckPushNotifications(items: items))
                }
                public func appealActionedSubject(
                    subject: Bluesky.API.Tools.Ozone.Inbox.Request.AppealActionedSubject.Subject,
                    action: Bluesky.API.Tools.Ozone.Inbox.Request.AppealActionedSubject.Action? = nil,
                    reason: String? = nil,
                    modTool: Bluesky.ComAtprotoModerationCreateReportModTool? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneInboxDefsSubjectView {
                    try await self.contract.tools.ozone.inbox.appealActionedSubject(
                        Bluesky.API.Tools.Ozone.Inbox.Request.AppealActionedSubject(subject: subject, action: action, reason: reason, modTool: modTool)
                    )
                }
                public func claimPushNotifications(limit: Int64? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Inbox.Reply.ClaimPushNotifications {
                    try await self.contract.tools.ozone.inbox.claimPushNotifications(Bluesky.API.Tools.Ozone.Inbox.Request.ClaimPushNotifications(limit: limit))
                }
                public func getAccountStatus(did: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Inbox.Reply.GetAccountStatus {
                    try await self.contract.tools.ozone.inbox.getAccountStatus(Bluesky.API.Tools.Ozone.Inbox.Request.GetAccountStatusQuery(did: did))
                }
                public func getActionedSubject(
                    subject: String,
                    did: String? = nil,
                    limit: Int64? = nil,
                    cursor: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneInboxDefsSubjectViewDetail {
                    try await self.contract.tools.ozone.inbox.getActionedSubject(
                        Bluesky.API.Tools.Ozone.Inbox.Request.GetActionedSubjectQuery(subject: subject, did: did, limit: limit, cursor: cursor)
                    )
                }
                public func getNotificationPreferences(did: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Inbox.Reply.GetNotificationPreferences {
                    try await self.contract.tools.ozone.inbox.getNotificationPreferences(Bluesky.API.Tools.Ozone.Inbox.Request.GetNotificationPreferencesQuery(did: did))
                }
                public func getPushPreference(
                    recipientDid: String,
                    category: Bluesky.API.Tools.Ozone.Inbox.Request.GetPushPreferenceQuery.Category
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Inbox.Reply.GetPushPreference {
                    try await self.contract.tools.ozone.inbox.getPushPreference(Bluesky.API.Tools.Ozone.Inbox.Request.GetPushPreferenceQuery(recipientDid: recipientDid, category: category))
                }
                public func getReport(id: Int64, did: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Inbox.Reply.GetReport {
                    try await self.contract.tools.ozone.inbox.getReport(Bluesky.API.Tools.Ozone.Inbox.Request.GetReportQuery(id: id, did: did))
                }
                public func getUnreadCount(section: String? = nil, did: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Inbox.Reply.GetUnreadCount {
                    try await self.contract.tools.ozone.inbox.getUnreadCount(Bluesky.API.Tools.Ozone.Inbox.Request.GetUnreadCountQuery(section: section, did: did))
                }
                public func listActionedSubjects(
                    did: String? = nil,
                    filter: Bluesky.API.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery.Filter? = nil,
                    sortField: Bluesky.API.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery.SortField? = nil,
                    sortDirection: Bluesky.API.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery.SortDirection? = nil,
                    limit: Int64? = nil,
                    cursor: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Inbox.Reply.ListActionedSubjects {
                    try await self.contract.tools.ozone.inbox.listActionedSubjects(
                        Bluesky.API.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery(did: did, filter: filter, sortField: sortField, sortDirection: sortDirection, limit: limit, cursor: cursor)
                    )
                }
                public func listNotifications(
                    section: String? = nil,
                    reasons: [String]? = nil,
                    unreadOnly: Bool? = nil,
                    limit: Int64? = nil,
                    cursor: String? = nil,
                    did: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Inbox.Reply.ListNotifications {
                    try await self.contract.tools.ozone.inbox.listNotifications(
                        Bluesky.API.Tools.Ozone.Inbox.Request.ListNotificationsQuery(section: section, reasons: reasons, unreadOnly: unreadOnly, limit: limit, cursor: cursor, did: did)
                    )
                }
                public func listReports(
                    did: String? = nil,
                    filter: Bluesky.API.Tools.Ozone.Inbox.Request.ListReportsQuery.Filter? = nil,
                    sortField: Bluesky.API.Tools.Ozone.Inbox.Request.ListReportsQuery.SortField? = nil,
                    sortDirection: Bluesky.API.Tools.Ozone.Inbox.Request.ListReportsQuery.SortDirection? = nil,
                    limit: Int64? = nil,
                    cursor: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Inbox.Reply.ListReports {
                    try await self.contract.tools.ozone.inbox.listReports(
                        Bluesky.API.Tools.Ozone.Inbox.Request.ListReportsQuery(did: did, filter: filter, sortField: sortField, sortDirection: sortDirection, limit: limit, cursor: cursor)
                    )
                }
                public func putNotificationPreferences(
                    reports: Bool? = nil,
                    account: Bool? = nil,
                    labels: Bool? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Inbox.Reply.PutNotificationPreferences {
                    try await self.contract.tools.ozone.inbox.putNotificationPreferences(
                        Bluesky.API.Tools.Ozone.Inbox.Request.PutNotificationPreferences(reports: reports, account: account, labels: labels)
                    )
                }
                public func updateSeen(
                    sections: [Bluesky.API.Tools.Ozone.Inbox.Request.UpdateSeen.Sections],
                    seenAt: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Inbox.Reply.UpdateSeen {
                    try await self.contract.tools.ozone.inbox.updateSeen(Bluesky.API.Tools.Ozone.Inbox.Request.UpdateSeen(sections: sections, seenAt: seenAt))
                }
            }

            public struct Moderation: Sendable {
                let contract: Bluesky.API
                public func cancelScheduledActions(subjects: [String], comment: String? = nil) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneModerationCancelScheduledActionsCancellationResults {
                    try await self.contract.tools.ozone.moderation.cancelScheduledActions(Bluesky.API.Tools.Ozone.Moderation.Request.CancelScheduledActions(subjects: subjects, comment: comment))
                }
                public func emitEvent(
                    event: Bluesky.API.Tools.Ozone.Moderation.Request.EmitEvent.Event,
                    subject: Bluesky.API.Tools.Ozone.Moderation.Request.EmitEvent.Subject,
                    createdBy: String,
                    subjectBlobCids: [String]? = nil,
                    modTool: Bluesky.ToolsOzoneModerationDefsModTool? = nil,
                    externalId: String? = nil,
                    reportAction: Bluesky.ToolsOzoneModerationEmitEventReportAction? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneModerationDefsModEventView {
                    try await self.contract.tools.ozone.moderation.emitEvent(
                        Bluesky.API.Tools.Ozone.Moderation.Request.EmitEvent(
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
                    event: Bluesky.API.Tools.Ozone.Moderation.Request.EmitEvents.Event,
                    subjects: [Bluesky.ToolsOzoneModerationEmitEventsSubjectEntry],
                    createdBy: String,
                    modTool: Bluesky.ToolsOzoneModerationDefsModTool? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Moderation.Reply.EmitEvents {
                    try await self.contract.tools.ozone.moderation.emitEvents(
                        Bluesky.API.Tools.Ozone.Moderation.Request.EmitEvents(event: event, subjects: subjects, createdBy: createdBy, modTool: modTool)
                    )
                }
                public func getAccountPreferences(did: String) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Moderation.Reply.GetAccountPreferences {
                    try await self.contract.tools.ozone.moderation.getAccountPreferences(Bluesky.API.Tools.Ozone.Moderation.Request.GetAccountPreferencesQuery(did: did))
                }
                public func getAccountTimeline(did: String) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Moderation.Reply.GetAccountTimeline {
                    try await self.contract.tools.ozone.moderation.getAccountTimeline(Bluesky.API.Tools.Ozone.Moderation.Request.GetAccountTimelineQuery(did: did))
                }
                public func getEvent(id: Int64) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneModerationDefsModEventViewDetail {
                    try await self.contract.tools.ozone.moderation.getEvent(Bluesky.API.Tools.Ozone.Moderation.Request.GetEventQuery(id: id))
                }
                public func getRecord(uri: String, cid: String? = nil) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneModerationDefsRecordViewDetail {
                    try await self.contract.tools.ozone.moderation.getRecord(Bluesky.API.Tools.Ozone.Moderation.Request.GetRecordQuery(uri: uri, cid: cid))
                }
                public func getRecords(uris: [String]) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Moderation.Reply.GetRecords {
                    try await self.contract.tools.ozone.moderation.getRecords(Bluesky.API.Tools.Ozone.Moderation.Request.GetRecordsQuery(uris: uris))
                }
                public func getRepo(did: String) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneModerationDefsRepoViewDetail {
                    try await self.contract.tools.ozone.moderation.getRepo(Bluesky.API.Tools.Ozone.Moderation.Request.GetRepoQuery(did: did))
                }
                public func getReporterStats(dids: [String]) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Moderation.Reply.GetReporterStats {
                    try await self.contract.tools.ozone.moderation.getReporterStats(Bluesky.API.Tools.Ozone.Moderation.Request.GetReporterStatsQuery(dids: dids))
                }
                public func getRepos(dids: [String]) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Moderation.Reply.GetRepos {
                    try await self.contract.tools.ozone.moderation.getRepos(Bluesky.API.Tools.Ozone.Moderation.Request.GetReposQuery(dids: dids))
                }
                public func getSubjects(subjects: [String]) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Moderation.Reply.GetSubjects {
                    try await self.contract.tools.ozone.moderation.getSubjects(Bluesky.API.Tools.Ozone.Moderation.Request.GetSubjectsQuery(subjects: subjects))
                }
                public func listScheduledActions(
                    statuses: [Bluesky.API.Tools.Ozone.Moderation.Request.ListScheduledActions.Statuses],
                    startsAfter: String? = nil,
                    endsBefore: String? = nil,
                    subjects: [String]? = nil,
                    limit: Int64? = nil,
                    cursor: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Moderation.Reply.ListScheduledActions {
                    try await self.contract.tools.ozone.moderation.listScheduledActions(
                        Bluesky.API.Tools.Ozone.Moderation.Request.ListScheduledActions(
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
                    createdBy: String? = nil,
                    sortDirection: Bluesky.API.Tools.Ozone.Moderation.Request.QueryEventsQuery.SortDirection? = nil,
                    createdAfter: String? = nil,
                    createdBefore: String? = nil,
                    subject: String? = nil,
                    collections: [String]? = nil,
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
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Moderation.Reply.QueryEvents {
                    try await self.contract.tools.ozone.moderation.queryEvents(
                        Bluesky.API.Tools.Ozone.Moderation.Request.QueryEventsQuery(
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
                    subject: String? = nil,
                    comment: String? = nil,
                    reportedAfter: String? = nil,
                    reportedBefore: String? = nil,
                    reviewedAfter: String? = nil,
                    hostingDeletedAfter: String? = nil,
                    hostingDeletedBefore: String? = nil,
                    hostingUpdatedAfter: String? = nil,
                    hostingUpdatedBefore: String? = nil,
                    hostingStatuses: [String]? = nil,
                    reviewedBefore: String? = nil,
                    includeMuted: Bool? = nil,
                    onlyMuted: Bool? = nil,
                    reviewState: String? = nil,
                    ignoreSubjects: [String]? = nil,
                    lastReviewedBy: String? = nil,
                    sortField: Bluesky.API.Tools.Ozone.Moderation.Request.QueryStatusesQuery.SortField? = nil,
                    sortDirection: Bluesky.API.Tools.Ozone.Moderation.Request.QueryStatusesQuery.SortDirection? = nil,
                    takendown: Bool? = nil,
                    appealed: Bool? = nil,
                    limit: Int64? = nil,
                    tags: [String]? = nil,
                    excludeTags: [String]? = nil,
                    cursor: String? = nil,
                    collections: [String]? = nil,
                    subjectType: String? = nil,
                    minPriorityScore: Int64? = nil,
                    minStrikeCount: Int64? = nil,
                    ageAssuranceState: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Moderation.Reply.QueryStatuses {
                    try await self.contract.tools.ozone.moderation.queryStatuses(
                        Bluesky.API.Tools.Ozone.Moderation.Request.QueryStatusesQuery(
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
                    subjects: [String],
                    createdBy: String,
                    scheduling: Bluesky.ToolsOzoneModerationScheduleActionSchedulingConfig,
                    modTool: Bluesky.ToolsOzoneModerationDefsModTool? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneModerationScheduleActionScheduledActionResults {
                    try await self.contract.tools.ozone.moderation.scheduleAction(
                        Bluesky.API.Tools.Ozone.Moderation.Request.ScheduleAction(action: action, subjects: subjects, createdBy: createdBy, scheduling: scheduling, modTool: modTool)
                    )
                }
                public func searchRepos(
                    term: String? = nil,
                    q: String? = nil,
                    limit: Int64? = nil,
                    cursor: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Moderation.Reply.SearchRepos {
                    try await self.contract.tools.ozone.moderation.searchRepos(Bluesky.API.Tools.Ozone.Moderation.Request.SearchReposQuery(term: term, q: q, limit: limit, cursor: cursor))
                }
            }

            public struct Queue: Sendable {
                let contract: Bluesky.API
                public func assignModerator(queueId: Int64, did: String) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneQueueDefsAssignmentView {
                    try await self.contract.tools.ozone.queue.assignModerator(Bluesky.API.Tools.Ozone.Queue.Request.AssignModerator(queueId: queueId, did: did))
                }
                public func createQueue(
                    name: String,
                    subjectTypes: [Bluesky.API.Tools.Ozone.Queue.Request.CreateQueue.SubjectTypes]? = nil,
                    collection: String? = nil,
                    reportTypes: [String]? = nil,
                    reporterTags: [String]? = nil,
                    accountTags: [String]? = nil,
                    description: String? = nil,
                    recommendedPolicies: [String]? = nil,
                    recommendedLabels: [String]? = nil,
                    strictAccess: Bool? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Queue.Reply.CreateQueue {
                    try await self.contract.tools.ozone.queue.createQueue(
                        Bluesky.API.Tools.Ozone.Queue.Request.CreateQueue(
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
                public func deleteQueue(queueId: Int64, migrateToQueueId: Int64? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Queue.Reply.DeleteQueue {
                    try await self.contract.tools.ozone.queue.deleteQueue(Bluesky.API.Tools.Ozone.Queue.Request.DeleteQueue(queueId: queueId, migrateToQueueId: migrateToQueueId))
                }
                public func getAssignments(
                    onlyActive: Bool? = nil,
                    queueIds: [Int64]? = nil,
                    dids: [String]? = nil,
                    limit: Int64? = nil,
                    cursor: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Queue.Reply.GetAssignments {
                    try await self.contract.tools.ozone.queue.getAssignments(
                        Bluesky.API.Tools.Ozone.Queue.Request.GetAssignmentsQuery(onlyActive: onlyActive, queueIds: queueIds, dids: dids, limit: limit, cursor: cursor)
                    )
                }
                public func listQueues(
                    enabled: Bool? = nil,
                    subjectType: String? = nil,
                    collection: String? = nil,
                    reportTypes: [String]? = nil,
                    limit: Int64? = nil,
                    cursor: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Queue.Reply.ListQueues {
                    try await self.contract.tools.ozone.queue.listQueues(
                        Bluesky.API.Tools.Ozone.Queue.Request.ListQueuesQuery(
                            enabled: enabled,
                            subjectType: subjectType,
                            collection: collection,
                            reportTypes: reportTypes,
                            limit: limit,
                            cursor: cursor
                        )
                    )
                }
                public func routeReports(startReportId: Int64, endReportId: Int64) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Queue.Reply.RouteReports {
                    try await self.contract.tools.ozone.queue.routeReports(Bluesky.API.Tools.Ozone.Queue.Request.RouteReports(startReportId: startReportId, endReportId: endReportId))
                }
                public func unassignModerator(queueId: Int64, did: String) async throws(Bluesky.Failure) {
                    try await self.contract.tools.ozone.queue.unassignModerator(Bluesky.API.Tools.Ozone.Queue.Request.UnassignModerator(queueId: queueId, did: did))
                }
                public func updateQueue(
                    queueId: Int64,
                    name: String? = nil,
                    enabled: Bool? = nil,
                    description: String? = nil,
                    recommendedPolicies: [String]? = nil,
                    recommendedLabels: [String]? = nil,
                    strictAccess: Bool? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Queue.Reply.UpdateQueue {
                    try await self.contract.tools.ozone.queue.updateQueue(
                        Bluesky.API.Tools.Ozone.Queue.Request.UpdateQueue(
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

            public struct Report: Sendable {
                let contract: Bluesky.API
                public func assignModerator(
                    reportId: Int64,
                    queueId: Int64? = nil,
                    did: String? = nil,
                    isPermanent: Bool? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneReportDefsAssignmentView {
                    try await self.contract.tools.ozone.report.assignModerator(
                        Bluesky.API.Tools.Ozone.Report.Request.AssignModerator(reportId: reportId, queueId: queueId, did: did, isPermanent: isPermanent)
                    )
                }
                public func closeReports(
                    subject: String,
                    includeAllOwned: Bool? = nil,
                    reportId: Int64? = nil,
                    reportTypes: [String]? = nil,
                    excludedReportTypes: [String]? = nil,
                    actionEventId: Int64? = nil,
                    internalNote: String? = nil,
                    isAutomated: Bool? = nil,
                    meta: JSON? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Report.Reply.CloseReports {
                    try await self.contract.tools.ozone.report.closeReports(
                        Bluesky.API.Tools.Ozone.Report.Request.CloseReports(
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
                    activity: Bluesky.API.Tools.Ozone.Report.Request.CreateActivity.Activity,
                    reportId: Int64? = nil,
                    eventId: Int64? = nil,
                    internalNote: String? = nil,
                    publicNote: String? = nil,
                    isAutomated: Bool? = nil,
                    meta: JSON? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Report.Reply.CreateActivity {
                    try await self.contract.tools.ozone.report.createActivity(
                        Bluesky.API.Tools.Ozone.Report.Request.CreateActivity(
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
                    dids: [String]? = nil,
                    limit: Int64? = nil,
                    cursor: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Report.Reply.GetAssignments {
                    try await self.contract.tools.ozone.report.getAssignments(
                        Bluesky.API.Tools.Ozone.Report.Request.GetAssignmentsQuery(onlyActive: onlyActive, reportIds: reportIds, dids: dids, limit: limit, cursor: cursor)
                    )
                }
                public func getHistoricalStats(
                    queueId: Int64? = nil,
                    moderatorDid: String? = nil,
                    reportTypes: [String]? = nil,
                    startDate: String? = nil,
                    endDate: String? = nil,
                    limit: Int64? = nil,
                    cursor: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Report.Reply.GetHistoricalStats {
                    try await self.contract.tools.ozone.report.getHistoricalStats(
                        Bluesky.API.Tools.Ozone.Report.Request.GetHistoricalStatsQuery(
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
                public func getLatestReport() async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Report.Reply.GetLatestReport { try await self.contract.tools.ozone.report.getLatestReport() }
                public func getLiveStats(
                    queueId: Int64? = nil,
                    moderatorDid: String? = nil,
                    reportTypes: [String]? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Report.Reply.GetLiveStats {
                    try await self.contract.tools.ozone.report.getLiveStats(
                        Bluesky.API.Tools.Ozone.Report.Request.GetLiveStatsQuery(queueId: queueId, moderatorDid: moderatorDid, reportTypes: reportTypes)
                    )
                }
                public func getReport(id: Int64) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneReportDefsReportView {
                    try await self.contract.tools.ozone.report.getReport(Bluesky.API.Tools.Ozone.Report.Request.GetReportQuery(id: id))
                }
                public func getStatGroupDetails(
                    queueId: Int64? = nil,
                    moderatorDid: String? = nil,
                    reportTypes: [String]? = nil,
                    startDate: String? = nil,
                    endDate: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Report.Reply.GetStatGroupDetails {
                    try await self.contract.tools.ozone.report.getStatGroupDetails(
                        Bluesky.API.Tools.Ozone.Report.Request.GetStatGroupDetailsQuery(queueId: queueId, moderatorDid: moderatorDid, reportTypes: reportTypes, startDate: startDate, endDate: endDate)
                    )
                }
                public func listActivities(reportId: Int64, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Report.Reply.ListActivities {
                    try await self.contract.tools.ozone.report.listActivities(Bluesky.API.Tools.Ozone.Report.Request.ListActivitiesQuery(reportId: reportId, limit: limit, cursor: cursor))
                }
                public func queryActivities(
                    activityTypes: [String]? = nil,
                    createdAfter: String? = nil,
                    createdBefore: String? = nil,
                    sortDirection: Bluesky.API.Tools.Ozone.Report.Request.QueryActivitiesQuery.SortDirection? = nil,
                    limit: Int64? = nil,
                    cursor: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Report.Reply.QueryActivities {
                    try await self.contract.tools.ozone.report.queryActivities(
                        Bluesky.API.Tools.Ozone.Report.Request.QueryActivitiesQuery(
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
                    moderator: String,
                    createdAfter: String,
                    createdBefore: String,
                    types: [String]? = nil,
                    limit: Int64? = nil,
                    cursor: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Report.Reply.QueryModeratorActivity {
                    try await self.contract.tools.ozone.report.queryModeratorActivity(
                        Bluesky.API.Tools.Ozone.Report.Request.QueryModeratorActivityQuery(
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
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Report.Reply.QueryReports {
                    try await self.contract.tools.ozone.report.queryReports(
                        Bluesky.API.Tools.Ozone.Report.Request.QueryReportsQuery(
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
                public func reassignQueue(reportId: Int64, queueId: Int64, comment: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Report.Reply.ReassignQueue {
                    try await self.contract.tools.ozone.report.reassignQueue(Bluesky.API.Tools.Ozone.Report.Request.ReassignQueue(reportId: reportId, queueId: queueId, comment: comment))
                }
                public func refreshStats(startDate: String, endDate: String, queueIds: [Int64]? = nil) async throws(Bluesky.Failure) -> JSON {
                    try await self.contract.tools.ozone.report.refreshStats(Bluesky.API.Tools.Ozone.Report.Request.RefreshStats(startDate: startDate, endDate: endDate, queueIds: queueIds))
                }
                public func unassignModerator(reportId: Int64) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneReportDefsAssignmentView {
                    try await self.contract.tools.ozone.report.unassignModerator(Bluesky.API.Tools.Ozone.Report.Request.UnassignModerator(reportId: reportId))
                }
            }

            public struct Safelink: Sendable {
                let contract: Bluesky.API
                public func addRule(
                    url: String,
                    pattern: Bluesky.API.Tools.Ozone.Safelink.Request.AddRule.Pattern,
                    action: Bluesky.API.Tools.Ozone.Safelink.Request.AddRule.Action,
                    reason: Bluesky.API.Tools.Ozone.Safelink.Request.AddRule.Reason,
                    source: String? = nil,
                    comment: String? = nil,
                    createdBy: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneSafelinkDefsEvent {
                    try await self.contract.tools.ozone.safelink.addRule(
                        Bluesky.API.Tools.Ozone.Safelink.Request.AddRule(url: url, pattern: pattern, action: action, reason: reason, source: source, comment: comment, createdBy: createdBy)
                    )
                }
                public func queryEvents(
                    cursor: String? = nil,
                    limit: Int64? = nil,
                    urls: [String]? = nil,
                    patternType: String? = nil,
                    sortDirection: Bluesky.API.Tools.Ozone.Safelink.Request.QueryEvents.SortDirection? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Safelink.Reply.QueryEvents {
                    try await self.contract.tools.ozone.safelink.queryEvents(
                        Bluesky.API.Tools.Ozone.Safelink.Request.QueryEvents(cursor: cursor, limit: limit, urls: urls, patternType: patternType, sortDirection: sortDirection)
                    )
                }
                public func queryRules(
                    cursor: String? = nil,
                    limit: Int64? = nil,
                    urls: [String]? = nil,
                    patternType: String? = nil,
                    actions: [String]? = nil,
                    reason: String? = nil,
                    source: String? = nil,
                    createdBy: String? = nil,
                    sortDirection: Bluesky.API.Tools.Ozone.Safelink.Request.QueryRules.SortDirection? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Safelink.Reply.QueryRules {
                    try await self.contract.tools.ozone.safelink.queryRules(
                        Bluesky.API.Tools.Ozone.Safelink.Request.QueryRules(
                            cursor: cursor,
                            limit: limit,
                            urls: urls,
                            patternType: patternType,
                            actions: actions,
                            reason: reason,
                            source: source,
                            createdBy: createdBy,
                            sortDirection: sortDirection
                        )
                    )
                }
                public func removeRule(
                    url: String,
                    pattern: Bluesky.API.Tools.Ozone.Safelink.Request.RemoveRule.Pattern,
                    source: String? = nil,
                    comment: String? = nil,
                    createdBy: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneSafelinkDefsEvent {
                    try await self.contract.tools.ozone.safelink.removeRule(
                        Bluesky.API.Tools.Ozone.Safelink.Request.RemoveRule(url: url, pattern: pattern, source: source, comment: comment, createdBy: createdBy)
                    )
                }
                public func syncSource(source: String, rules: [Bluesky.ToolsOzoneSafelinkSyncSourceSourceRule]) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Safelink.Reply.SyncSource {
                    try await self.contract.tools.ozone.safelink.syncSource(Bluesky.API.Tools.Ozone.Safelink.Request.SyncSource(source: source, rules: rules))
                }
                public func updateRule(
                    url: String,
                    pattern: Bluesky.API.Tools.Ozone.Safelink.Request.UpdateRule.Pattern,
                    action: Bluesky.API.Tools.Ozone.Safelink.Request.UpdateRule.Action,
                    reason: Bluesky.API.Tools.Ozone.Safelink.Request.UpdateRule.Reason,
                    source: String? = nil,
                    comment: String? = nil,
                    createdBy: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneSafelinkDefsEvent {
                    try await self.contract.tools.ozone.safelink.updateRule(
                        Bluesky.API.Tools.Ozone.Safelink.Request.UpdateRule(url: url, pattern: pattern, action: action, reason: reason, source: source, comment: comment, createdBy: createdBy)
                    )
                }
            }

            public struct Server: Sendable {
                let contract: Bluesky.API
                public func getCapabilities() async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Server.Reply.GetCapabilities { try await self.contract.tools.ozone.server.getCapabilities() }
                public func getConfig() async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Server.Reply.GetConfig { try await self.contract.tools.ozone.server.getConfig() }
            }

            public struct Set: Sendable {
                let contract: Bluesky.API
                public func addValues(name: String, values: [String]) async throws(Bluesky.Failure) {
                    try await self.contract.tools.ozone.set.addValues(Bluesky.API.Tools.Ozone.Set.Request.AddValues(name: name, values: values))
                }
                public func deleteSet(name: String) async throws(Bluesky.Failure) -> JSON {
                    try await self.contract.tools.ozone.set.deleteSet(Bluesky.API.Tools.Ozone.Set.Request.DeleteSet(name: name))
                }
                public func deleteValues(name: String, values: [String]) async throws(Bluesky.Failure) {
                    try await self.contract.tools.ozone.set.deleteValues(Bluesky.API.Tools.Ozone.Set.Request.DeleteValues(name: name, values: values))
                }
                public func getValues(name: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Set.Reply.GetValues {
                    try await self.contract.tools.ozone.set.getValues(Bluesky.API.Tools.Ozone.Set.Request.GetValuesQuery(name: name, limit: limit, cursor: cursor))
                }
                public func querySets(
                    limit: Int64? = nil,
                    cursor: String? = nil,
                    namePrefix: String? = nil,
                    sortBy: Bluesky.API.Tools.Ozone.Set.Request.QuerySetsQuery.SortBy? = nil,
                    sortDirection: Bluesky.API.Tools.Ozone.Set.Request.QuerySetsQuery.SortDirection? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Set.Reply.QuerySets {
                    try await self.contract.tools.ozone.set.querySets(
                        Bluesky.API.Tools.Ozone.Set.Request.QuerySetsQuery(limit: limit, cursor: cursor, namePrefix: namePrefix, sortBy: sortBy, sortDirection: sortDirection)
                    )
                }
                public func upsertSet(name: String, description: String? = nil) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneSetDefsSetView {
                    try await self.contract.tools.ozone.set.upsertSet(Bluesky.API.Tools.Ozone.Set.Request.UpsertSet(name: name, description: description))
                }
            }

            public struct Setting: Sendable {
                let contract: Bluesky.API
                public func listOptions(
                    limit: Int64? = nil,
                    cursor: String? = nil,
                    scope: String? = nil,
                    prefix: String? = nil,
                    keys: [String]? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Setting.Reply.ListOptions {
                    try await self.contract.tools.ozone.setting.listOptions(
                        Bluesky.API.Tools.Ozone.Setting.Request.ListOptionsQuery(limit: limit, cursor: cursor, scope: scope, prefix: prefix, keys: keys)
                    )
                }
                public func removeOptions(keys: [String], scope: Bluesky.API.Tools.Ozone.Setting.Request.RemoveOptions.Scope) async throws(Bluesky.Failure) -> JSON {
                    try await self.contract.tools.ozone.setting.removeOptions(Bluesky.API.Tools.Ozone.Setting.Request.RemoveOptions(keys: keys, scope: scope))
                }
                public func upsertOption(
                    key: String,
                    scope: Bluesky.API.Tools.Ozone.Setting.Request.UpsertOption.Scope,
                    value: JSON,
                    description: String? = nil,
                    managerRole: Bluesky.API.Tools.Ozone.Setting.Request.UpsertOption.ManagerRole? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Setting.Reply.UpsertOption {
                    try await self.contract.tools.ozone.setting.upsertOption(
                        Bluesky.API.Tools.Ozone.Setting.Request.UpsertOption(key: key, scope: scope, value: value, description: description, managerRole: managerRole)
                    )
                }
            }

            public struct Signature: Sendable {
                let contract: Bluesky.API
                public func findCorrelation(dids: [String]) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Signature.Reply.FindCorrelation {
                    try await self.contract.tools.ozone.signature.findCorrelation(Bluesky.API.Tools.Ozone.Signature.Request.FindCorrelationQuery(dids: dids))
                }
                public func findRelatedAccounts(did: String, cursor: String? = nil, limit: Int64? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Signature.Reply.FindRelatedAccounts {
                    try await self.contract.tools.ozone.signature.findRelatedAccounts(Bluesky.API.Tools.Ozone.Signature.Request.FindRelatedAccountsQuery(did: did, cursor: cursor, limit: limit))
                }
                public func searchAccounts(values: [String], cursor: String? = nil, limit: Int64? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Signature.Reply.SearchAccounts {
                    try await self.contract.tools.ozone.signature.searchAccounts(Bluesky.API.Tools.Ozone.Signature.Request.SearchAccountsQuery(values: values, cursor: cursor, limit: limit))
                }
            }

            public struct Team: Sendable {
                let contract: Bluesky.API
                public func addMember(did: String, role: Bluesky.API.Tools.Ozone.Team.Request.AddMember.Role) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneTeamDefsMember {
                    try await self.contract.tools.ozone.team.addMember(Bluesky.API.Tools.Ozone.Team.Request.AddMember(did: did, role: role))
                }
                public func deleteMember(did: String) async throws(Bluesky.Failure) {
                    try await self.contract.tools.ozone.team.deleteMember(Bluesky.API.Tools.Ozone.Team.Request.DeleteMember(did: did))
                }
                public func listMembers(
                    q: String? = nil,
                    disabled: Bool? = nil,
                    roles: [String]? = nil,
                    limit: Int64? = nil,
                    cursor: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Team.Reply.ListMembers {
                    try await self.contract.tools.ozone.team.listMembers(Bluesky.API.Tools.Ozone.Team.Request.ListMembersQuery(q: q, disabled: disabled, roles: roles, limit: limit, cursor: cursor))
                }
                public func listOnlineMembers(limit: Int64? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Team.Reply.ListOnlineMembers {
                    try await self.contract.tools.ozone.team.listOnlineMembers(Bluesky.API.Tools.Ozone.Team.Request.ListOnlineMembersQuery(limit: limit))
                }
                public func updateMember(
                    did: String,
                    disabled: Bool? = nil,
                    role: Bluesky.API.Tools.Ozone.Team.Request.UpdateMember.Role? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneTeamDefsMember {
                    try await self.contract.tools.ozone.team.updateMember(Bluesky.API.Tools.Ozone.Team.Request.UpdateMember(did: did, disabled: disabled, role: role))
                }
            }

            public struct Verification: Sendable {
                let contract: Bluesky.API
                public func grantVerifications(
                    verifications: [Bluesky.ToolsOzoneVerificationGrantVerificationsVerificationInput]
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Verification.Reply.GrantVerifications {
                    try await self.contract.tools.ozone.verification.grantVerifications(Bluesky.API.Tools.Ozone.Verification.Request.GrantVerifications(verifications: verifications))
                }
                public func listVerifications(
                    cursor: String? = nil,
                    limit: Int64? = nil,
                    createdAfter: String? = nil,
                    createdBefore: String? = nil,
                    issuers: [String]? = nil,
                    subjects: [String]? = nil,
                    sortDirection: Bluesky.API.Tools.Ozone.Verification.Request.ListVerificationsQuery.SortDirection? = nil,
                    isRevoked: Bool? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Verification.Reply.ListVerifications {
                    try await self.contract.tools.ozone.verification.listVerifications(
                        Bluesky.API.Tools.Ozone.Verification.Request.ListVerificationsQuery(
                            cursor: cursor,
                            limit: limit,
                            createdAfter: createdAfter,
                            createdBefore: createdBefore,
                            issuers: issuers,
                            subjects: subjects,
                            sortDirection: sortDirection,
                            isRevoked: isRevoked
                        )
                    )
                }
                public func revokeVerifications(uris: [String], revokeReason: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Verification.Reply.RevokeVerifications {
                    try await self.contract.tools.ozone.verification.revokeVerifications(Bluesky.API.Tools.Ozone.Verification.Request.RevokeVerifications(uris: uris, revokeReason: revokeReason))
                }
            }
        }
    }
}
