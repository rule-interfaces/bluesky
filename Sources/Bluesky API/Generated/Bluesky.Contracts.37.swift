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
    public struct Inbox: Inbox.Interface, Sendable {
        public protocol Interface {
            func ackPushNotifications(_ request: Bluesky.API.Tools.Ozone.Inbox.Request.AckPushNotifications) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Inbox.Reply.AckPushNotifications
            func appealActionedSubject(_ request: Bluesky.API.Tools.Ozone.Inbox.Request.AppealActionedSubject) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneInboxDefsSubjectView
            func claimPushNotifications(
                _ request: Bluesky.API.Tools.Ozone.Inbox.Request.ClaimPushNotifications
            ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Inbox.Reply.ClaimPushNotifications
            func getAccountStatus(_ query: Bluesky.API.Tools.Ozone.Inbox.Request.GetAccountStatusQuery) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Inbox.Reply.GetAccountStatus
            func getActionedSubject(_ query: Bluesky.API.Tools.Ozone.Inbox.Request.GetActionedSubjectQuery) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneInboxDefsSubjectViewDetail
            func getNotificationPreferences(
                _ query: Bluesky.API.Tools.Ozone.Inbox.Request.GetNotificationPreferencesQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Inbox.Reply.GetNotificationPreferences
            func getPushPreference(_ query: Bluesky.API.Tools.Ozone.Inbox.Request.GetPushPreferenceQuery) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Inbox.Reply.GetPushPreference
            func getReport(_ query: Bluesky.API.Tools.Ozone.Inbox.Request.GetReportQuery) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Inbox.Reply.GetReport
            func getUnreadCount(_ query: Bluesky.API.Tools.Ozone.Inbox.Request.GetUnreadCountQuery) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Inbox.Reply.GetUnreadCount
            func listActionedSubjects(
                _ query: Bluesky.API.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Inbox.Reply.ListActionedSubjects
            func listNotifications(_ query: Bluesky.API.Tools.Ozone.Inbox.Request.ListNotificationsQuery) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Inbox.Reply.ListNotifications
            func listReports(_ query: Bluesky.API.Tools.Ozone.Inbox.Request.ListReportsQuery) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Inbox.Reply.ListReports
            func putNotificationPreferences(
                _ request: Bluesky.API.Tools.Ozone.Inbox.Request.PutNotificationPreferences
            ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Inbox.Reply.PutNotificationPreferences
            func updateSeen(_ request: Bluesky.API.Tools.Ozone.Inbox.Request.UpdateSeen) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Inbox.Reply.UpdateSeen
        }
    }
}

extension Bluesky.API.Tools.Ozone.Inbox: HTTP.Interface {}

extension Bluesky.API.Tools.Ozone.Inbox.AckPushNotifications: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.inbox.ackPushNotifications"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Inbox.Request.AckPushNotifications.self)
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.AppealActionedSubject: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.inbox.appealActionedSubject"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Inbox.Request.AppealActionedSubject.self)
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.ClaimPushNotifications: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.inbox.claimPushNotifications"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Inbox.Request.ClaimPushNotifications.self)
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.GetAccountStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.inbox.getAccountStatus"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Inbox.Request.GetAccountStatusQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.GetActionedSubject: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.inbox.getActionedSubject"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Inbox.Request.GetActionedSubjectQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.GetNotificationPreferences: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.inbox.getNotificationPreferences"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Inbox.Request.GetNotificationPreferencesQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.GetPushPreference: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.inbox.getPushPreference"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Inbox.Request.GetPushPreferenceQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.GetReport: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.inbox.getReport"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Inbox.Request.GetReportQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.GetUnreadCount: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.inbox.getUnreadCount"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Inbox.Request.GetUnreadCountQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.ListActionedSubjects: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.inbox.listActionedSubjects"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.ListNotifications: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.inbox.listNotifications"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Inbox.Request.ListNotificationsQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.ListReports: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.inbox.listReports"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Inbox.Request.ListReportsQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.PutNotificationPreferences: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.inbox.putNotificationPreferences"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Inbox.Request.PutNotificationPreferences.self)
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.UpdateSeen: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.inbox.updateSeen"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Inbox.Request.UpdateSeen.self)
    }
}

extension Bluesky.API.Tools.Ozone.Inbox {
    public enum Request {}
}

extension Bluesky.API.Tools.Ozone.Inbox.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AckPushNotifications: Hashable, Sendable, JSON.Coded {
        public var items: [Bluesky.ToolsOzoneInboxAckPushNotificationsItem]

        public init(items: [Bluesky.ToolsOzoneInboxAckPushNotificationsItem]) {
            self.items = items
        }
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppealActionedSubject: Hashable, Sendable, JSON.Coded {
        public var subject: Bluesky.API.Tools.Ozone.Inbox.Request.AppealActionedSubject.Subject
        public var action: Bluesky.API.Tools.Ozone.Inbox.Request.AppealActionedSubject.Action?
        public var reason: String?
        @Named("modTool")
        public var modTool: Bluesky.ComAtprotoModerationCreateReportModTool?

        public init(
            subject: Bluesky.API.Tools.Ozone.Inbox.Request.AppealActionedSubject.Subject,
            action: Bluesky.API.Tools.Ozone.Inbox.Request.AppealActionedSubject.Action? = nil,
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

extension Bluesky.API.Tools.Ozone.Inbox.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimPushNotifications: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?

        public init(limit: Int64? = nil) {
            self.limit = limit
        }
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountStatusQuery: Hashable, Sendable, Form.Coded {
        public var did: String?

        public init(did: String? = nil) {
            self.did = did
        }
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetActionedSubjectQuery: Hashable, Sendable, Form.Coded {
        public var subject: String
        public var did: String?
        public var limit: Int64?
        public var cursor: String?

        public init(subject: String, did: String? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.subject = subject
            self.did = did
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNotificationPreferencesQuery: Hashable, Sendable, Form.Coded {
        public var did: String?

        public init(did: String? = nil) {
            self.did = did
        }
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetPushPreferenceQuery: Hashable, Sendable, Form.Coded {
        @Named("recipientDid")
        public var recipientDid: String
        public var category: Bluesky.API.Tools.Ozone.Inbox.Request.GetPushPreferenceQuery.Category

        public init(recipientDid: String, category: Bluesky.API.Tools.Ozone.Inbox.Request.GetPushPreferenceQuery.Category) {
            self.recipientDid = recipientDid
            self.category = category
        }
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetReportQuery: Hashable, Sendable, Form.Coded {
        public var id: Int64
        public var did: String?

        public init(id: Int64, did: String? = nil) {
            self.id = id
            self.did = did
        }
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetUnreadCountQuery: Hashable, Sendable, Form.Coded {
        public var section: String?
        public var did: String?

        public init(section: String? = nil, did: String? = nil) {
            self.section = section
            self.did = did
        }
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListActionedSubjectsQuery: Hashable, Sendable, Form.Coded {
        public var did: String?
        public var filter: Bluesky.API.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery.Filter?
        @Named("sortField")
        public var sortField: Bluesky.API.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery.SortField?
        @Named("sortDirection")
        public var sortDirection: Bluesky.API.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery.SortDirection?
        public var limit: Int64?
        public var cursor: String?

        public init(
            did: String? = nil,
            filter: Bluesky.API.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery.Filter? = nil,
            sortField: Bluesky.API.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery.SortField? = nil,
            sortDirection: Bluesky.API.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery.SortDirection? = nil,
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

extension Bluesky.API.Tools.Ozone.Inbox.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListNotificationsQuery: Hashable, Sendable, Form.Coded {
        public var section: String?
        public var reasons: [String]?
        @Named("unreadOnly")
        public var unreadOnly: Bool?
        public var limit: Int64?
        public var cursor: String?
        public var did: String?

        public init(section: String? = nil, reasons: [String]? = nil, unreadOnly: Bool? = nil, limit: Int64? = nil, cursor: String? = nil, did: String? = nil) {
            self.section = section
            self.reasons = reasons
            self.unreadOnly = unreadOnly
            self.limit = limit
            self.cursor = cursor
            self.did = did
        }
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListReportsQuery: Hashable, Sendable, Form.Coded {
        public var did: String?
        public var filter: Bluesky.API.Tools.Ozone.Inbox.Request.ListReportsQuery.Filter?
        @Named("sortField")
        public var sortField: Bluesky.API.Tools.Ozone.Inbox.Request.ListReportsQuery.SortField?
        @Named("sortDirection")
        public var sortDirection: Bluesky.API.Tools.Ozone.Inbox.Request.ListReportsQuery.SortDirection?
        public var limit: Int64?
        public var cursor: String?

        public init(
            did: String? = nil,
            filter: Bluesky.API.Tools.Ozone.Inbox.Request.ListReportsQuery.Filter? = nil,
            sortField: Bluesky.API.Tools.Ozone.Inbox.Request.ListReportsQuery.SortField? = nil,
            sortDirection: Bluesky.API.Tools.Ozone.Inbox.Request.ListReportsQuery.SortDirection? = nil,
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

extension Bluesky.API.Tools.Ozone.Inbox.Request {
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

extension Bluesky.API.Tools.Ozone.Inbox.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSeen: Hashable, Sendable, JSON.Coded {
        public var sections: [Bluesky.API.Tools.Ozone.Inbox.Request.UpdateSeen.Sections]
        @Named("seenAt")
        public var seenAt: String?

        public init(sections: [Bluesky.API.Tools.Ozone.Inbox.Request.UpdateSeen.Sections], seenAt: String? = nil) {
            self.sections = sections
            self.seenAt = seenAt
        }
    }
}

extension Bluesky.API.Tools.Ozone.Inbox {
    public enum Reply {}
}

extension Bluesky.API.Tools.Ozone.Inbox.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AckPushNotifications: Hashable, Sendable, JSON.Coded {
        public var acknowledged: [Int64]

        public init(acknowledged: [Int64]) {
            self.acknowledged = acknowledged
        }
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.Reply {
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

extension Bluesky.API.Tools.Ozone.Inbox.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountStatus: Hashable, Sendable, JSON.Coded {
        public var src: String
        public var standing: Bluesky.API.Tools.Ozone.Inbox.Reply.GetAccountStatus.Standing
        @Named("updatedAt")
        public var updatedAt: String
        @Named("hasActiveStrikes")
        public var hasActiveStrikes: Bool?
        public var enforcement: Bluesky.ToolsOzoneInboxDefsEnforcementView?
        @Named("expiresAt")
        public var expiresAt: String?

        public init(
            src: String,
            standing: Bluesky.API.Tools.Ozone.Inbox.Reply.GetAccountStatus.Standing,
            updatedAt: String,
            hasActiveStrikes: Bool? = nil,
            enforcement: Bluesky.ToolsOzoneInboxDefsEnforcementView? = nil,
            expiresAt: String? = nil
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

extension Bluesky.API.Tools.Ozone.Inbox.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetNotificationPreferences: Hashable, Sendable, JSON.Coded {
        public var preferences: Bluesky.ToolsOzoneInboxDefsNotificationPreferences

        public init(preferences: Bluesky.ToolsOzoneInboxDefsNotificationPreferences) {
            self.preferences = preferences
        }
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPushPreference: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.Reply {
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

extension Bluesky.API.Tools.Ozone.Inbox.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUnreadCount: Hashable, Sendable, JSON.Coded {
        @Named("unreadCounts")
        public var unreadCounts: Bluesky.ToolsOzoneInboxGetUnreadCountUnreadCounts

        public init(unreadCounts: Bluesky.ToolsOzoneInboxGetUnreadCountUnreadCounts) {
            self.unreadCounts = unreadCounts
        }
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.Reply {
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

extension Bluesky.API.Tools.Ozone.Inbox.Reply {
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

extension Bluesky.API.Tools.Ozone.Inbox.Reply {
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

extension Bluesky.API.Tools.Ozone.Inbox.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutNotificationPreferences: Hashable, Sendable, JSON.Coded {
        public var preferences: Bluesky.ToolsOzoneInboxDefsNotificationPreferences

        public init(preferences: Bluesky.ToolsOzoneInboxDefsNotificationPreferences) {
            self.preferences = preferences
        }
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSeen: Hashable, Sendable, JSON.Coded {
        @Named("seenAt")
        public var seenAt: String

        public init(seenAt: String) {
            self.seenAt = seenAt
        }
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.Request.AppealActionedSubject {
    public enum Action: Hashable, Sendable, JSON.Coded {
        indirect case toolsOzoneInboxAppealActionedSubjectActionRef(Bluesky.ToolsOzoneInboxAppealActionedSubjectActionRef)
        indirect case toolsOzoneInboxAppealActionedSubjectLabelRef(Bluesky.ToolsOzoneInboxAppealActionedSubjectLabelRef)
        indirect case toolsOzoneInboxAppealActionedSubjectTakedownRef(Bluesky.ToolsOzoneInboxAppealActionedSubjectTakedownRef)
        case other(JSON)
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
}

extension Bluesky.API.Tools.Ozone.Inbox.Request.AppealActionedSubject {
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

extension Bluesky.API.Tools.Ozone.Inbox.Reply.GetAccountStatus {
    public enum Standing: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case good
        case warning
        case atRisk
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "good": .good
                case "warning": .warning
                case "atRisk": .atRisk
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .good: "good"
            case .warning: "warning"
            case .atRisk: "atRisk"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.Request.GetPushPreferenceQuery {
    public enum Category: String, Hashable, Sendable, Form.Coded {
        case reports
        case account
        case labels
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery {
    public enum Filter: String, Hashable, Sendable, Form.Coded {
        case all
        case pending
        case resolved
        case unread
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded {
        case createdAt
        case updatedAt
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.Request.ListActionedSubjectsQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.Request.ListReportsQuery {
    public enum Filter: String, Hashable, Sendable, Form.Coded {
        case all
        case pending
        case resolved
        case unread
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.Request.ListReportsQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded {
        case createdAt
        case updatedAt
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.Request.ListReportsQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}

extension Bluesky.API.Tools.Ozone.Inbox.Request.UpdateSeen {
    public enum Sections: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case reports
        case subjects
        case accountStatus
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "reports": .reports
                case "subjects": .subjects
                case "accountStatus": .accountStatus
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .reports: "reports"
            case .subjects: "subjects"
            case .accountStatus: "accountStatus"
            case .other(let value): value
            }
        }
    }
}
