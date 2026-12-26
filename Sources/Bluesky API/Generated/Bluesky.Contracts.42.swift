public import Bluesky
public import Bluesky_API_Contracts_3
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import W3C_DID

extension Bluesky.Path.Tools.Ozone {
    public struct Inbox: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Tools.Ozone {
    public var inbox: Bluesky.Path.Tools.Ozone.Inbox { .init(contract: contract) }
}

extension Bluesky.Path.Tools.Ozone.Inbox {
    public func ackPushNotifications(items: [Bluesky.ToolsOzoneInboxAckPushNotificationsItem]) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Inbox.Reply.AckPushNotifications {
        try await self.contract.tools.ozone.inbox.ackPushNotifications(BlueskyContracts3.Tools.Ozone.Inbox.Request.AckPushNotifications(items: items))
    }

    public func appealActionedSubject(
        subject: BlueskyContracts3.Tools.Ozone.Inbox.Request.AppealActionedSubject.Subject,
        action: BlueskyContracts3.Tools.Ozone.Inbox.Request.AppealActionedSubject.Action? = nil,
        reason: String? = nil,
        modTool: Bluesky.ComAtprotoModerationCreateReportModTool? = nil
    ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneInboxDefsSubjectView {
        try await self.contract.tools.ozone.inbox.appealActionedSubject(
            BlueskyContracts3.Tools.Ozone.Inbox.Request.AppealActionedSubject(subject: subject, action: action, reason: reason, modTool: modTool)
        )
    }

    public func claimPushNotifications(limit: Int64? = nil) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Inbox.Reply.ClaimPushNotifications {
        try await self.contract.tools.ozone.inbox.claimPushNotifications(BlueskyContracts3.Tools.Ozone.Inbox.Request.ClaimPushNotifications(limit: limit))
    }

    public func getAccountStatus(did: Coder::Coder.Text<W3C.DID>? = nil) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Inbox.Reply.GetAccountStatus {
        try await self.contract.tools.ozone.inbox.getAccountStatus(BlueskyContracts3.Tools.Ozone.Inbox.Request.GetAccountStatusQuery(did: did))
    }

    public func getActionedSubject(
        subject: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        did: Coder::Coder.Text<W3C.DID>? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneInboxDefsSubjectViewDetail {
        try await self.contract.tools.ozone.inbox.getActionedSubject(BlueskyContracts3.Tools.Ozone.Inbox.Request.GetActionedSubjectQuery(subject: subject, did: did, limit: limit, cursor: cursor))
    }

    public func getNotificationPreferences(did: Coder::Coder.Text<W3C.DID>? = nil) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Inbox.Reply.GetNotificationPreferences {
        try await self.contract.tools.ozone.inbox.getNotificationPreferences(BlueskyContracts3.Tools.Ozone.Inbox.Request.GetNotificationPreferencesQuery(did: did))
    }

    public func getPushPreference(
        recipientDid: Coder::Coder.Text<W3C.DID>,
        category: BlueskyContracts3.Tools.Ozone.Inbox.Request.GetPushPreferenceQuery.Category
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Inbox.Reply.GetPushPreference {
        try await self.contract.tools.ozone.inbox.getPushPreference(BlueskyContracts3.Tools.Ozone.Inbox.Request.GetPushPreferenceQuery(recipientDid: recipientDid, category: category))
    }

    public func getReport(id: Int64, did: Coder::Coder.Text<W3C.DID>? = nil) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Inbox.Reply.GetReport {
        try await self.contract.tools.ozone.inbox.getReport(BlueskyContracts3.Tools.Ozone.Inbox.Request.GetReportQuery(id: id, did: did))
    }

    public func getUnreadCount(section: String? = nil, did: Coder::Coder.Text<W3C.DID>? = nil) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Inbox.Reply.GetUnreadCount {
        try await self.contract.tools.ozone.inbox.getUnreadCount(BlueskyContracts3.Tools.Ozone.Inbox.Request.GetUnreadCountQuery(section: section, did: did))
    }

    public func listActionedSubjects(
        did: Coder::Coder.Text<W3C.DID>? = nil,
        filter: BlueskyContracts3.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery.Filter? = nil,
        sortField: BlueskyContracts3.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery.SortField? = nil,
        sortDirection: BlueskyContracts3.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery.SortDirection? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Inbox.Reply.ListActionedSubjects {
        try await self.contract.tools.ozone.inbox.listActionedSubjects(
            BlueskyContracts3.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery(did: did, filter: filter, sortField: sortField, sortDirection: sortDirection, limit: limit, cursor: cursor)
        )
    }

    public func listNotifications(
        section: String? = nil,
        reasons: [String]? = nil,
        unreadOnly: Bool? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        did: Coder::Coder.Text<W3C.DID>? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Inbox.Reply.ListNotifications {
        try await self.contract.tools.ozone.inbox.listNotifications(
            BlueskyContracts3.Tools.Ozone.Inbox.Request.ListNotificationsQuery(section: section, reasons: reasons, unreadOnly: unreadOnly, limit: limit, cursor: cursor, did: did)
        )
    }

    public func listReports(
        did: Coder::Coder.Text<W3C.DID>? = nil,
        filter: BlueskyContracts3.Tools.Ozone.Inbox.Request.ListReportsQuery.Filter? = nil,
        sortField: BlueskyContracts3.Tools.Ozone.Inbox.Request.ListReportsQuery.SortField? = nil,
        sortDirection: BlueskyContracts3.Tools.Ozone.Inbox.Request.ListReportsQuery.SortDirection? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Inbox.Reply.ListReports {
        try await self.contract.tools.ozone.inbox.listReports(
            BlueskyContracts3.Tools.Ozone.Inbox.Request.ListReportsQuery(did: did, filter: filter, sortField: sortField, sortDirection: sortDirection, limit: limit, cursor: cursor)
        )
    }

    public func putNotificationPreferences(
        reports: Bool? = nil,
        account: Bool? = nil,
        labels: Bool? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Inbox.Reply.PutNotificationPreferences {
        try await self.contract.tools.ozone.inbox.putNotificationPreferences(BlueskyContracts3.Tools.Ozone.Inbox.Request.PutNotificationPreferences(reports: reports, account: account, labels: labels))
    }

    public func updateSeen(
        sections: [BlueskyContracts3.Tools.Ozone.Inbox.Request.UpdateSeen.Sections],
        seenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Inbox.Reply.UpdateSeen {
        try await self.contract.tools.ozone.inbox.updateSeen(BlueskyContracts3.Tools.Ozone.Inbox.Request.UpdateSeen(sections: sections, seenAt: seenAt))
    }
}
