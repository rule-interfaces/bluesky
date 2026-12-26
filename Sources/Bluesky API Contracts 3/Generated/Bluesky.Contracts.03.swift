public import Bluesky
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
    public struct Inbox: Inbox.Interface, Sendable {
        public protocol Interface {
            func ackPushNotifications(
                _ request: BlueskyContracts3.Tools.Ozone.Inbox.Request.AckPushNotifications
            ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Inbox.Reply.AckPushNotifications
            func appealActionedSubject(_ request: BlueskyContracts3.Tools.Ozone.Inbox.Request.AppealActionedSubject) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneInboxDefsSubjectView
            func claimPushNotifications(
                _ request: BlueskyContracts3.Tools.Ozone.Inbox.Request.ClaimPushNotifications
            ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Inbox.Reply.ClaimPushNotifications
            func getAccountStatus(
                _ query: BlueskyContracts3.Tools.Ozone.Inbox.Request.GetAccountStatusQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Inbox.Reply.GetAccountStatus
            func getActionedSubject(_ query: BlueskyContracts3.Tools.Ozone.Inbox.Request.GetActionedSubjectQuery) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneInboxDefsSubjectViewDetail
            func getNotificationPreferences(
                _ query: BlueskyContracts3.Tools.Ozone.Inbox.Request.GetNotificationPreferencesQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Inbox.Reply.GetNotificationPreferences
            func getPushPreference(
                _ query: BlueskyContracts3.Tools.Ozone.Inbox.Request.GetPushPreferenceQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Inbox.Reply.GetPushPreference
            func getReport(_ query: BlueskyContracts3.Tools.Ozone.Inbox.Request.GetReportQuery) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Inbox.Reply.GetReport
            func getUnreadCount(_ query: BlueskyContracts3.Tools.Ozone.Inbox.Request.GetUnreadCountQuery) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Inbox.Reply.GetUnreadCount
            func listActionedSubjects(
                _ query: BlueskyContracts3.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Inbox.Reply.ListActionedSubjects
            func listNotifications(
                _ query: BlueskyContracts3.Tools.Ozone.Inbox.Request.ListNotificationsQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Inbox.Reply.ListNotifications
            func listReports(_ query: BlueskyContracts3.Tools.Ozone.Inbox.Request.ListReportsQuery) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Inbox.Reply.ListReports
            func putNotificationPreferences(
                _ request: BlueskyContracts3.Tools.Ozone.Inbox.Request.PutNotificationPreferences
            ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Inbox.Reply.PutNotificationPreferences
            func updateSeen(_ request: BlueskyContracts3.Tools.Ozone.Inbox.Request.UpdateSeen) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Inbox.Reply.UpdateSeen
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox: HTTP.Interface {}

extension BlueskyContracts3.Tools.Ozone.Inbox.AckPushNotifications: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.inbox.ackPushNotifications"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Inbox.Request.AckPushNotifications.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.AppealActionedSubject: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.inbox.appealActionedSubject"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Inbox.Request.AppealActionedSubject.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.ClaimPushNotifications: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.inbox.claimPushNotifications"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Inbox.Request.ClaimPushNotifications.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.GetAccountStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.inbox.getAccountStatus"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Inbox.Request.GetAccountStatusQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.GetActionedSubject: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.inbox.getActionedSubject"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Inbox.Request.GetActionedSubjectQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.GetNotificationPreferences: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.inbox.getNotificationPreferences"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Inbox.Request.GetNotificationPreferencesQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.GetPushPreference: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.inbox.getPushPreference"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Inbox.Request.GetPushPreferenceQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.GetReport: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.inbox.getReport"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Inbox.Request.GetReportQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.GetUnreadCount: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.inbox.getUnreadCount"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Inbox.Request.GetUnreadCountQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.ListActionedSubjects: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.inbox.listActionedSubjects"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.ListNotifications: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.inbox.listNotifications"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Inbox.Request.ListNotificationsQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.ListReports: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.inbox.listReports"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Inbox.Request.ListReportsQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.PutNotificationPreferences: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.inbox.putNotificationPreferences"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Inbox.Request.PutNotificationPreferences.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.UpdateSeen: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.inbox.updateSeen"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Inbox.Request.UpdateSeen.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox {
    public enum Request {}
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AckPushNotifications: Hashable, Sendable, JSON.Coded {
        public var items: [Bluesky.ToolsOzoneInboxAckPushNotificationsItem]

        public init(items: [Bluesky.ToolsOzoneInboxAckPushNotificationsItem]) {
            self.items = items
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppealActionedSubject: Hashable, Sendable, JSON.Coded {
        public var subject: BlueskyContracts3.Tools.Ozone.Inbox.Request.AppealActionedSubject.Subject
        public var action: BlueskyContracts3.Tools.Ozone.Inbox.Request.AppealActionedSubject.Action?
        public var reason: String?
        @Named("modTool")
        public var modTool: Bluesky.ComAtprotoModerationCreateReportModTool?

        public init(
            subject: BlueskyContracts3.Tools.Ozone.Inbox.Request.AppealActionedSubject.Subject,
            action: BlueskyContracts3.Tools.Ozone.Inbox.Request.AppealActionedSubject.Action? = nil,
            reason: String? = nil,
            modTool: Bluesky.ComAtprotoModerationCreateReportModTool? = nil
        ) {
            self.subject = subject
            self.action = action
            self.reason = reason
            self.modTool = modTool
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimPushNotifications: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?

        public init(limit: Int64? = nil) {
            self.limit = limit
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountStatusQuery: Hashable, Sendable, Form.Coded {
        public var did: Coder::Coder.Text<W3C.DID>?

        public init(did: Coder::Coder.Text<W3C.DID>? = nil) {
            self.did = did
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetActionedSubjectQuery: Hashable, Sendable, Form.Coded {
        public var subject: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var did: Coder::Coder.Text<W3C.DID>?
        public var limit: Int64?
        public var cursor: String?

        public init(subject: Coder::Coder.Text<IETF.RFC.`3986`.URI>, did: Coder::Coder.Text<W3C.DID>? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.subject = subject
            self.did = did
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNotificationPreferencesQuery: Hashable, Sendable, Form.Coded {
        public var did: Coder::Coder.Text<W3C.DID>?

        public init(did: Coder::Coder.Text<W3C.DID>? = nil) {
            self.did = did
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetPushPreferenceQuery: Hashable, Sendable, Form.Coded {
        @Named("recipientDid")
        public var recipientDid: Coder::Coder.Text<W3C.DID>
        public var category: BlueskyContracts3.Tools.Ozone.Inbox.Request.GetPushPreferenceQuery.Category

        public init(recipientDid: Coder::Coder.Text<W3C.DID>, category: BlueskyContracts3.Tools.Ozone.Inbox.Request.GetPushPreferenceQuery.Category) {
            self.recipientDid = recipientDid
            self.category = category
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetReportQuery: Hashable, Sendable, Form.Coded {
        public var id: Int64
        public var did: Coder::Coder.Text<W3C.DID>?

        public init(id: Int64, did: Coder::Coder.Text<W3C.DID>? = nil) {
            self.id = id
            self.did = did
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetUnreadCountQuery: Hashable, Sendable, Form.Coded {
        public var section: String?
        public var did: Coder::Coder.Text<W3C.DID>?

        public init(section: String? = nil, did: Coder::Coder.Text<W3C.DID>? = nil) {
            self.section = section
            self.did = did
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListActionedSubjectsQuery: Hashable, Sendable, Form.Coded {
        public var did: Coder::Coder.Text<W3C.DID>?
        public var filter: BlueskyContracts3.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery.Filter?
        @Named("sortField")
        public var sortField: BlueskyContracts3.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery.SortField?
        @Named("sortDirection")
        public var sortDirection: BlueskyContracts3.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery.SortDirection?
        public var limit: Int64?
        public var cursor: String?

        public init(
            did: Coder::Coder.Text<W3C.DID>? = nil,
            filter: BlueskyContracts3.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery.Filter? = nil,
            sortField: BlueskyContracts3.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery.SortField? = nil,
            sortDirection: BlueskyContracts3.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery.SortDirection? = nil,
            limit: Int64? = nil,
            cursor: String? = nil
        ) {
            self.did = did
            self.filter = filter
            self.sortField = sortField
            self.sortDirection = sortDirection
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListNotificationsQuery: Hashable, Sendable, Form.Coded {
        public var section: String?
        public var reasons: [String]?
        @Named("unreadOnly")
        public var unreadOnly: Bool?
        public var limit: Int64?
        public var cursor: String?
        public var did: Coder::Coder.Text<W3C.DID>?

        public init(section: String? = nil, reasons: [String]? = nil, unreadOnly: Bool? = nil, limit: Int64? = nil, cursor: String? = nil, did: Coder::Coder.Text<W3C.DID>? = nil) {
            self.section = section
            self.reasons = reasons
            self.unreadOnly = unreadOnly
            self.limit = limit
            self.cursor = cursor
            self.did = did
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListReportsQuery: Hashable, Sendable, Form.Coded {
        public var did: Coder::Coder.Text<W3C.DID>?
        public var filter: BlueskyContracts3.Tools.Ozone.Inbox.Request.ListReportsQuery.Filter?
        @Named("sortField")
        public var sortField: BlueskyContracts3.Tools.Ozone.Inbox.Request.ListReportsQuery.SortField?
        @Named("sortDirection")
        public var sortDirection: BlueskyContracts3.Tools.Ozone.Inbox.Request.ListReportsQuery.SortDirection?
        public var limit: Int64?
        public var cursor: String?

        public init(
            did: Coder::Coder.Text<W3C.DID>? = nil,
            filter: BlueskyContracts3.Tools.Ozone.Inbox.Request.ListReportsQuery.Filter? = nil,
            sortField: BlueskyContracts3.Tools.Ozone.Inbox.Request.ListReportsQuery.SortField? = nil,
            sortDirection: BlueskyContracts3.Tools.Ozone.Inbox.Request.ListReportsQuery.SortDirection? = nil,
            limit: Int64? = nil,
            cursor: String? = nil
        ) {
            self.did = did
            self.filter = filter
            self.sortField = sortField
            self.sortDirection = sortDirection
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutNotificationPreferences: Hashable, Sendable, JSON.Coded {
        public var reports: Bool?
        public var account: Bool?
        public var labels: Bool?

        public init(reports: Bool? = nil, account: Bool? = nil, labels: Bool? = nil) {
            self.reports = reports
            self.account = account
            self.labels = labels
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSeen: Hashable, Sendable, JSON.Coded {
        public var sections: [BlueskyContracts3.Tools.Ozone.Inbox.Request.UpdateSeen.Sections]
        @Named("seenAt")
        public var seenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(sections: [BlueskyContracts3.Tools.Ozone.Inbox.Request.UpdateSeen.Sections], seenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.sections = sections
            self.seenAt = seenAt
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox {
    public enum Reply {}
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AckPushNotifications: Hashable, Sendable, JSON.Coded {
        public var acknowledged: [Int64]

        public init(acknowledged: [Int64]) {
            self.acknowledged = acknowledged
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimPushNotifications: Hashable, Sendable, JSON.Coded {
        public var processed: Int64
        public var expired: Int64
        public var suppressed: Int64
        public var notifications: [Bluesky.ToolsOzoneInboxClaimPushNotificationsItem]

        public init(processed: Int64, expired: Int64, suppressed: Int64, notifications: [Bluesky.ToolsOzoneInboxClaimPushNotificationsItem]) {
            self.processed = processed
            self.expired = expired
            self.suppressed = suppressed
            self.notifications = notifications
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountStatus: Hashable, Sendable, JSON.Coded {
        public var src: Coder::Coder.Text<W3C.DID>
        public var standing: BlueskyContracts3.Tools.Ozone.Inbox.Reply.GetAccountStatus.Standing
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("hasActiveStrikes")
        public var hasActiveStrikes: Bool?
        public var enforcement: Bluesky.ToolsOzoneInboxDefsEnforcementView?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            src: Coder::Coder.Text<W3C.DID>,
            standing: BlueskyContracts3.Tools.Ozone.Inbox.Reply.GetAccountStatus.Standing,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            hasActiveStrikes: Bool? = nil,
            enforcement: Bluesky.ToolsOzoneInboxDefsEnforcementView? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.src = src
            self.standing = standing
            self.updatedAt = updatedAt
            self.hasActiveStrikes = hasActiveStrikes
            self.enforcement = enforcement
            self.expiresAt = expiresAt
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetNotificationPreferences: Hashable, Sendable, JSON.Coded {
        public var preferences: Bluesky.ToolsOzoneInboxDefsNotificationPreferences

        public init(preferences: Bluesky.ToolsOzoneInboxDefsNotificationPreferences) {
            self.preferences = preferences
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPushPreference: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetReport: Hashable, Sendable, JSON.Coded {
        public var report: Bluesky.ToolsOzoneInboxGetReportReportView
        public var resolution: Bluesky.ToolsOzoneInboxGetReportResolutionView?

        public init(report: Bluesky.ToolsOzoneInboxGetReportReportView, resolution: Bluesky.ToolsOzoneInboxGetReportResolutionView? = nil) {
            self.report = report
            self.resolution = resolution
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUnreadCount: Hashable, Sendable, JSON.Coded {
        @Named("unreadCounts")
        public var unreadCounts: Bluesky.ToolsOzoneInboxGetUnreadCountUnreadCounts

        public init(unreadCounts: Bluesky.ToolsOzoneInboxGetUnreadCountUnreadCounts) {
            self.unreadCounts = unreadCounts
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListActionedSubjects: Hashable, Sendable, JSON.Coded {
        public var subjects: [Bluesky.ToolsOzoneInboxDefsSubjectView]
        public var cursor: String?

        public init(subjects: [Bluesky.ToolsOzoneInboxDefsSubjectView], cursor: String? = nil) {
            self.subjects = subjects
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListNotifications: Hashable, Sendable, JSON.Coded {
        public var notifications: [Bluesky.ToolsOzoneInboxDefsNotification]
        public var cursor: String?

        public init(notifications: [Bluesky.ToolsOzoneInboxDefsNotification], cursor: String? = nil) {
            self.notifications = notifications
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListReports: Hashable, Sendable, JSON.Coded {
        public var reports: [Bluesky.ToolsOzoneInboxListReportsReportView]
        public var cursor: String?

        public init(reports: [Bluesky.ToolsOzoneInboxListReportsReportView], cursor: String? = nil) {
            self.reports = reports
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutNotificationPreferences: Hashable, Sendable, JSON.Coded {
        public var preferences: Bluesky.ToolsOzoneInboxDefsNotificationPreferences

        public init(preferences: Bluesky.ToolsOzoneInboxDefsNotificationPreferences) {
            self.preferences = preferences
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSeen: Hashable, Sendable, JSON.Coded {
        @Named("seenAt")
        public var seenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(seenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.seenAt = seenAt
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request.AppealActionedSubject.Action {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("tools.ozone.inbox.appealActionedSubject#actionRef") {
                    return .toolsOzoneInboxAppealActionedSubjectActionRef(try Bluesky.ToolsOzoneInboxAppealActionedSubjectActionRef.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.inbox.appealActionedSubject#labelRef") {
                    return .toolsOzoneInboxAppealActionedSubjectLabelRef(try Bluesky.ToolsOzoneInboxAppealActionedSubjectLabelRef.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.inbox.appealActionedSubject#takedownRef") {
                    return .toolsOzoneInboxAppealActionedSubjectTakedownRef(try Bluesky.ToolsOzoneInboxAppealActionedSubjectTakedownRef.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .toolsOzoneInboxAppealActionedSubjectActionRef(let value): try Bluesky.ToolsOzoneInboxAppealActionedSubjectActionRef.coder.json(value)
                case .toolsOzoneInboxAppealActionedSubjectLabelRef(let value): try Bluesky.ToolsOzoneInboxAppealActionedSubjectLabelRef.coder.json(value)
                case .toolsOzoneInboxAppealActionedSubjectTakedownRef(let value): try Bluesky.ToolsOzoneInboxAppealActionedSubjectTakedownRef.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request.AppealActionedSubject.Subject {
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

extension BlueskyContracts3.Tools.Ozone.Inbox.Request.AppealActionedSubject {
    public enum Action: Hashable, Sendable, JSON.Coded {
        indirect case toolsOzoneInboxAppealActionedSubjectActionRef(Bluesky.ToolsOzoneInboxAppealActionedSubjectActionRef)
        indirect case toolsOzoneInboxAppealActionedSubjectLabelRef(Bluesky.ToolsOzoneInboxAppealActionedSubjectLabelRef)
        indirect case toolsOzoneInboxAppealActionedSubjectTakedownRef(Bluesky.ToolsOzoneInboxAppealActionedSubjectTakedownRef)
        case other(JSON)
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request.AppealActionedSubject {
    public enum Subject: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoAdminDefsRepoRef(Bluesky.ComAtprotoAdminDefsRepoRef)
        indirect case comAtprotoRepoStrongRefMember(Bluesky.ComAtprotoRepoStrongRefMember)
        case other(JSON)
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Reply.GetAccountStatus.Standing {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "good": .good
            case "warning": .warning
            case "atRisk": .atRisk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .good: "good"
        case .warning: "warning"
        case .atRisk: "atRisk"
        case .other(let value): value
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Reply.GetAccountStatus {
    public enum Standing: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case good
        case warning
        case atRisk
        case other(String)
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request.GetPushPreferenceQuery.Category {
    public var description: String { rawValue }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request.GetPushPreferenceQuery {
    public enum Category: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case reports
        case account
        case labels
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery.Filter {
    public var description: String { rawValue }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery.SortField {
    public var description: String { rawValue }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery.SortDirection {
    public var description: String { rawValue }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery {
    public enum Filter: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case pending
        case resolved
        case unread
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt
        case updatedAt
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request.ListReportsQuery.Filter {
    public var description: String { rawValue }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request.ListReportsQuery.SortField {
    public var description: String { rawValue }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request.ListReportsQuery.SortDirection {
    public var description: String { rawValue }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request.ListReportsQuery {
    public enum Filter: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case pending
        case resolved
        case unread
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request.ListReportsQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt
        case updatedAt
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request.ListReportsQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request.UpdateSeen.Sections {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "reports": .reports
            case "subjects": .subjects
            case "accountStatus": .accountStatus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reports: "reports"
        case .subjects: "subjects"
        case .accountStatus: "accountStatus"
        case .other(let value): value
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Inbox.Request.UpdateSeen {
    public enum Sections: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reports
        case subjects
        case accountStatus
        case other(String)
    }
}
