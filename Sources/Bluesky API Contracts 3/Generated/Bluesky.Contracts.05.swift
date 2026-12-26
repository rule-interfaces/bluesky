public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_Form
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types
public import Coder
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
public import W3C_DID
import W3C_DID_Form
import W3C_DID_JSON

extension BlueskyContracts3.Tools.Ozone {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Queue: Queue.Interface, Sendable {
        public protocol Interface {
            func assignModerator(_ request: BlueskyContracts3.Tools.Ozone.Queue.Request.AssignModerator) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneQueueDefsAssignmentView
            func createQueue(_ request: BlueskyContracts3.Tools.Ozone.Queue.Request.CreateQueue) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Queue.Reply.CreateQueue
            func deleteQueue(_ request: BlueskyContracts3.Tools.Ozone.Queue.Request.DeleteQueue) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Queue.Reply.DeleteQueue
            func getAssignments(_ query: BlueskyContracts3.Tools.Ozone.Queue.Request.GetAssignmentsQuery) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Queue.Reply.GetAssignments
            func listQueues(_ query: BlueskyContracts3.Tools.Ozone.Queue.Request.ListQueuesQuery) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Queue.Reply.ListQueues
            func routeReports(_ request: BlueskyContracts3.Tools.Ozone.Queue.Request.RouteReports) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Queue.Reply.RouteReports
            func unassignModerator(_ request: BlueskyContracts3.Tools.Ozone.Queue.Request.UnassignModerator) async throws(Bluesky.Failure)
            func updateQueue(_ request: BlueskyContracts3.Tools.Ozone.Queue.Request.UpdateQueue) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Queue.Reply.UpdateQueue
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Queue: HTTP.Interface {}

extension BlueskyContracts3.Tools.Ozone.Queue.AssignModerator: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.queue.assignModerator"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Queue.Request.AssignModerator.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Queue.CreateQueue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.queue.createQueue"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Queue.Request.CreateQueue.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Queue.DeleteQueue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.queue.deleteQueue"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Queue.Request.DeleteQueue.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Queue.GetAssignments: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.queue.getAssignments"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Queue.Request.GetAssignmentsQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Queue.ListQueues: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.queue.listQueues"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Queue.Request.ListQueuesQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Queue.RouteReports: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.queue.routeReports"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Queue.Request.RouteReports.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Queue.UnassignModerator: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.queue.unassignModerator"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Queue.Request.UnassignModerator.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Queue.UpdateQueue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.queue.updateQueue"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Queue.Request.UpdateQueue.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Queue {
    public enum Request {}
}

extension BlueskyContracts3.Tools.Ozone.Queue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignModerator: Hashable, Sendable, JSON.Coded {
        @Named("queueId")
        public var queueId: Int64
        public var did: String

        public init(queueId: Int64, did: String) {
            self.queueId = queueId
            self.did = did
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Queue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateQueue: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("subjectTypes")
        public var subjectTypes: [BlueskyContracts3.Tools.Ozone.Queue.Request.CreateQueue.SubjectTypes]?
        public var collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>?
        @Named("reportTypes")
        public var reportTypes: [String]?
        @Named("reporterTags")
        public var reporterTags: [String]?
        @Named("accountTags")
        public var accountTags: [String]?
        public var description: String?
        @Named("recommendedPolicies")
        public var recommendedPolicies: [String]?
        @Named("recommendedLabels")
        public var recommendedLabels: [String]?
        @Named("strictAccess")
        public var strictAccess: Bool?

        public init(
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
        ) {
            self.name = name
            self.subjectTypes = subjectTypes
            self.collection = collection
            self.reportTypes = reportTypes
            self.reporterTags = reporterTags
            self.accountTags = accountTags
            self.description = description
            self.recommendedPolicies = recommendedPolicies
            self.recommendedLabels = recommendedLabels
            self.strictAccess = strictAccess
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Queue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteQueue: Hashable, Sendable, JSON.Coded {
        @Named("queueId")
        public var queueId: Int64
        @Named("migrateToQueueId")
        public var migrateToQueueId: Int64?

        public init(queueId: Int64, migrateToQueueId: Int64? = nil) {
            self.queueId = queueId
            self.migrateToQueueId = migrateToQueueId
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Queue.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAssignmentsQuery: Hashable, Sendable, Form.Coded {
        @Named("onlyActive")
        public var onlyActive: Bool?
        @Named("queueIds")
        public var queueIds: [Int64]?
        public var dids: [Coder::Coder.Text<W3C.DID>]?
        public var limit: Int64?
        public var cursor: String?

        public init(onlyActive: Bool? = nil, queueIds: [Int64]? = nil, dids: [Coder::Coder.Text<W3C.DID>]? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.onlyActive = onlyActive
            self.queueIds = queueIds
            self.dids = dids
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Queue.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQueuesQuery: Hashable, Sendable, Form.Coded {
        public var enabled: Bool?
        @Named("subjectType")
        public var subjectType: String?
        public var collection: String?
        @Named("reportTypes")
        public var reportTypes: [String]?
        public var limit: Int64?
        public var cursor: String?

        public init(enabled: Bool? = nil, subjectType: String? = nil, collection: String? = nil, reportTypes: [String]? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.enabled = enabled
            self.subjectType = subjectType
            self.collection = collection
            self.reportTypes = reportTypes
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Queue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RouteReports: Hashable, Sendable, JSON.Coded {
        @Named("startReportId")
        public var startReportId: Int64
        @Named("endReportId")
        public var endReportId: Int64

        public init(startReportId: Int64, endReportId: Int64) {
            self.startReportId = startReportId
            self.endReportId = endReportId
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Queue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnassignModerator: Hashable, Sendable, JSON.Coded {
        @Named("queueId")
        public var queueId: Int64
        public var did: Coder::Coder.Text<W3C.DID>

        public init(queueId: Int64, did: Coder::Coder.Text<W3C.DID>) {
            self.queueId = queueId
            self.did = did
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Queue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateQueue: Hashable, Sendable, JSON.Coded {
        @Named("queueId")
        public var queueId: Int64
        public var name: String?
        public var enabled: Bool?
        public var description: String?
        @Named("recommendedPolicies")
        public var recommendedPolicies: [String]?
        @Named("recommendedLabels")
        public var recommendedLabels: [String]?
        @Named("strictAccess")
        public var strictAccess: Bool?

        public init(
            queueId: Int64,
            name: String? = nil,
            enabled: Bool? = nil,
            description: String? = nil,
            recommendedPolicies: [String]? = nil,
            recommendedLabels: [String]? = nil,
            strictAccess: Bool? = nil
        ) {
            self.queueId = queueId
            self.name = name
            self.enabled = enabled
            self.description = description
            self.recommendedPolicies = recommendedPolicies
            self.recommendedLabels = recommendedLabels
            self.strictAccess = strictAccess
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Queue {
    public enum Reply {}
}

extension BlueskyContracts3.Tools.Ozone.Queue.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateQueue: Hashable, Sendable, JSON.Coded {
        public var queue: Bluesky.ToolsOzoneQueueDefsQueueView

        public init(queue: Bluesky.ToolsOzoneQueueDefsQueueView) {
            self.queue = queue
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Queue.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteQueue: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool
        @Named("reportsMigrated")
        public var reportsMigrated: Int64?

        public init(deleted: Bool, reportsMigrated: Int64? = nil) {
            self.deleted = deleted
            self.reportsMigrated = reportsMigrated
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Queue.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAssignments: Hashable, Sendable, JSON.Coded {
        public var assignments: [Bluesky.ToolsOzoneQueueDefsAssignmentView]
        public var cursor: String?

        public init(assignments: [Bluesky.ToolsOzoneQueueDefsAssignmentView], cursor: String? = nil) {
            self.assignments = assignments
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Queue.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListQueues: Hashable, Sendable, JSON.Coded {
        public var queues: [Bluesky.ToolsOzoneQueueDefsQueueView]
        public var cursor: String?

        public init(queues: [Bluesky.ToolsOzoneQueueDefsQueueView], cursor: String? = nil) {
            self.queues = queues
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Queue.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RouteReports: Hashable, Sendable, JSON.Coded {
        public var assigned: Int64
        public var unmatched: Int64

        public init(assigned: Int64, unmatched: Int64) {
            self.assigned = assigned
            self.unmatched = unmatched
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Queue.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateQueue: Hashable, Sendable, JSON.Coded {
        public var queue: Bluesky.ToolsOzoneQueueDefsQueueView

        public init(queue: Bluesky.ToolsOzoneQueueDefsQueueView) {
            self.queue = queue
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Queue.Request.CreateQueue.SubjectTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "record": .record
            case "message": .message
            case "conversation": .conversation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .record: "record"
        case .message: "message"
        case .conversation: "conversation"
        case .other(let value): value
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Queue.Request.CreateQueue {
    public enum SubjectTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case record
        case message
        case conversation
        case other(String)
    }
}
