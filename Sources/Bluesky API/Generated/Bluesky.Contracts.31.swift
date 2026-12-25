public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Bluesky.API.Com.Atproto {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sync: Sync.Interface, Sendable {
        public protocol Interface {
            func getBlob(_ query: Bluesky.API.Com.Atproto.Sync.Request.GetBlobQuery) async throws(Bluesky.Failure) -> [Byte]
            func getBlocks(_ query: Bluesky.API.Com.Atproto.Sync.Request.GetBlocksQuery) async throws(Bluesky.Failure) -> [Byte]
            func getCheckout(_ query: Bluesky.API.Com.Atproto.Sync.Request.GetCheckoutQuery) async throws(Bluesky.Failure) -> [Byte]
            func getHead(_ query: Bluesky.API.Com.Atproto.Sync.Request.GetHeadQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Sync.Reply.GetHead
            func getHostStatus(_ query: Bluesky.API.Com.Atproto.Sync.Request.GetHostStatusQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Sync.Reply.GetHostStatus
            func getLatestCommit(_ query: Bluesky.API.Com.Atproto.Sync.Request.GetLatestCommitQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Sync.Reply.GetLatestCommit
            func getRecord(_ query: Bluesky.API.Com.Atproto.Sync.Request.GetRecordQuery) async throws(Bluesky.Failure) -> [Byte]
            func getRepo(_ query: Bluesky.API.Com.Atproto.Sync.Request.GetRepoQuery) async throws(Bluesky.Failure) -> [Byte]
            func getRepoStatus(_ query: Bluesky.API.Com.Atproto.Sync.Request.GetRepoStatusQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Sync.Reply.GetRepoStatus
            func listBlobs(_ query: Bluesky.API.Com.Atproto.Sync.Request.ListBlobsQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Sync.Reply.ListBlobs
            func listHosts(_ query: Bluesky.API.Com.Atproto.Sync.Request.ListHostsQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Sync.Reply.ListHosts
            func listRepos(_ query: Bluesky.API.Com.Atproto.Sync.Request.ListReposQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Sync.Reply.ListRepos
            func listReposByCollection(
                _ query: Bluesky.API.Com.Atproto.Sync.Request.ListReposByCollectionQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Sync.Reply.ListReposByCollection
            func notifyOfUpdate(_ request: Bluesky.API.Com.Atproto.Sync.Request.NotifyOfUpdate) async throws(Bluesky.Failure)
            func requestCrawl(_ request: Bluesky.API.Com.Atproto.Sync.Request.RequestCrawl) async throws(Bluesky.Failure)
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync: HTTP.Interface {}

extension Bluesky.API.Com.Atproto.Sync.GetBlob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.getBlob"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Sync.Request.GetBlobQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Bluesky.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Bluesky.Failure.refusal)
    }
}

extension Bluesky.API.Com.Atproto.Sync.GetBlocks: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.getBlocks"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.ipld.car"))
        HTTP.Query.form(Bluesky.API.Com.Atproto.Sync.Request.GetBlocksQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Bluesky.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "vnd.ipld.car"), or: Bluesky.Failure.refusal)
    }
}

extension Bluesky.API.Com.Atproto.Sync.GetCheckout: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.getCheckout"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.ipld.car"))
        HTTP.Query.form(Bluesky.API.Com.Atproto.Sync.Request.GetCheckoutQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Bluesky.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "vnd.ipld.car"), or: Bluesky.Failure.refusal)
    }
}

extension Bluesky.API.Com.Atproto.Sync.GetHead: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.getHead"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Sync.Request.GetHeadQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Sync.GetHostStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.getHostStatus"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Sync.Request.GetHostStatusQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Sync.GetLatestCommit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.getLatestCommit"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Sync.Request.GetLatestCommitQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Sync.GetRecord: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.getRecord"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.ipld.car"))
        HTTP.Query.form(Bluesky.API.Com.Atproto.Sync.Request.GetRecordQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Bluesky.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "vnd.ipld.car"), or: Bluesky.Failure.refusal)
    }
}

extension Bluesky.API.Com.Atproto.Sync.GetRepo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.getRepo"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.ipld.car"))
        HTTP.Query.form(Bluesky.API.Com.Atproto.Sync.Request.GetRepoQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Bluesky.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "vnd.ipld.car"), or: Bluesky.Failure.refusal)
    }
}

extension Bluesky.API.Com.Atproto.Sync.GetRepoStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.getRepoStatus"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Sync.Request.GetRepoStatusQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Sync.ListBlobs: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.listBlobs"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Sync.Request.ListBlobsQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Sync.ListHosts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.listHosts"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Sync.Request.ListHostsQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Sync.ListRepos: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.listRepos"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Sync.Request.ListReposQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Sync.ListReposByCollection: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.listReposByCollection"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Sync.Request.ListReposByCollectionQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Sync.NotifyOfUpdate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.sync.notifyOfUpdate"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Sync.Request.NotifyOfUpdate.self)
    }
}

extension Bluesky.API.Com.Atproto.Sync.RequestCrawl: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.sync.requestCrawl"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Sync.Request.RequestCrawl.self)
    }
}

extension Bluesky.API.Com.Atproto.Sync {
    public enum Request {}
}

extension Bluesky.API.Com.Atproto.Sync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetBlobQuery: Hashable, Sendable, Form.Coded {
        public var did: String
        public var cid: String

        public init(did: String, cid: String) {
            self.did = did
            self.cid = cid
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetBlocksQuery: Hashable, Sendable, Form.Coded {
        public var did: String
        public var cids: [String]

        public init(did: String, cids: [String]) {
            self.did = did
            self.cids = cids
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetCheckoutQuery: Hashable, Sendable, Form.Coded {
        public var did: String

        public init(did: String) {
            self.did = did
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetHeadQuery: Hashable, Sendable, Form.Coded {
        public var did: String

        public init(did: String) {
            self.did = did
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetHostStatusQuery: Hashable, Sendable, Form.Coded {
        public var hostname: String

        public init(hostname: String) {
            self.hostname = hostname
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetLatestCommitQuery: Hashable, Sendable, Form.Coded {
        public var did: String

        public init(did: String) {
            self.did = did
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRecordQuery: Hashable, Sendable, Form.Coded {
        public var did: String
        public var collection: String
        public var rkey: String

        public init(did: String, collection: String, rkey: String) {
            self.did = did
            self.collection = collection
            self.rkey = rkey
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRepoQuery: Hashable, Sendable, Form.Coded {
        public var did: String
        public var since: String?

        public init(did: String, since: String? = nil) {
            self.did = did
            self.since = since
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRepoStatusQuery: Hashable, Sendable, Form.Coded {
        public var did: String

        public init(did: String) {
            self.did = did
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListBlobsQuery: Hashable, Sendable, Form.Coded {
        public var did: String
        public var since: String?
        public var limit: Int64?
        public var cursor: String?

        public init(did: String, since: String? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.did = did
            self.since = since
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListHostsQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListReposQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListReposByCollectionQuery: Hashable, Sendable, Form.Coded {
        public var collection: String
        public var limit: Int64?
        public var cursor: String?

        public init(collection: String, limit: Int64? = nil, cursor: String? = nil) {
            self.collection = collection
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotifyOfUpdate: Hashable, Sendable, JSON.Coded {
        public var hostname: String

        public init(hostname: String) {
            self.hostname = hostname
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestCrawl: Hashable, Sendable, JSON.Coded {
        public var hostname: String

        public init(hostname: String) {
            self.hostname = hostname
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync {
    public enum Reply {}
}

extension Bluesky.API.Com.Atproto.Sync.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetHead: Hashable, Sendable, JSON.Coded {
        public var root: String

        public init(root: String) {
            self.root = root
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetHostStatus: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var seq: Int64?
        @Named("accountCount")
        public var accountCount: Int64?
        public var status: Bluesky.API.Com.Atproto.Sync.Reply.GetHostStatus.Status?

        public init(hostname: String, seq: Int64? = nil, accountCount: Int64? = nil, status: Bluesky.API.Com.Atproto.Sync.Reply.GetHostStatus.Status? = nil) {
            self.hostname = hostname
            self.seq = seq
            self.accountCount = accountCount
            self.status = status
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLatestCommit: Hashable, Sendable, JSON.Coded {
        public var cid: String
        public var rev: String

        public init(cid: String, rev: String) {
            self.cid = cid
            self.rev = rev
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRepoStatus: Hashable, Sendable, JSON.Coded {
        public var did: String
        public var active: Bool
        public var status: Bluesky.API.Com.Atproto.Sync.Reply.GetRepoStatus.Status?
        public var rev: String?

        public init(did: String, active: Bool, status: Bluesky.API.Com.Atproto.Sync.Reply.GetRepoStatus.Status? = nil, rev: String? = nil) {
            self.did = did
            self.active = active
            self.status = status
            self.rev = rev
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBlobs: Hashable, Sendable, JSON.Coded {
        public var cids: [String]
        public var cursor: String?

        public init(cids: [String], cursor: String? = nil) {
            self.cids = cids
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListHosts: Hashable, Sendable, JSON.Coded {
        public var hosts: [Bluesky.ComAtprotoSyncListHostsHost]
        public var cursor: String?

        public init(hosts: [Bluesky.ComAtprotoSyncListHostsHost], cursor: String? = nil) {
            self.hosts = hosts
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRepos: Hashable, Sendable, JSON.Coded {
        public var repos: [Bluesky.ComAtprotoSyncListReposRepo]
        public var cursor: String?

        public init(repos: [Bluesky.ComAtprotoSyncListReposRepo], cursor: String? = nil) {
            self.repos = repos
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListReposByCollection: Hashable, Sendable, JSON.Coded {
        public var repos: [Bluesky.ComAtprotoSyncListReposByCollectionRepo]
        public var cursor: String?

        public init(repos: [Bluesky.ComAtprotoSyncListReposByCollectionRepo], cursor: String? = nil) {
            self.repos = repos
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync.Reply.GetHostStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case active
        case idle
        case offline
        case throttled
        case banned
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "active": .active
                case "idle": .idle
                case "offline": .offline
                case "throttled": .throttled
                case "banned": .banned
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .active: "active"
            case .idle: "idle"
            case .offline: "offline"
            case .throttled: "throttled"
            case .banned: "banned"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.API.Com.Atproto.Sync.Reply.GetRepoStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case takendown
        case suspended
        case deleted
        case deactivated
        case desynchronized
        case throttled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "takendown": .takendown
                case "suspended": .suspended
                case "deleted": .deleted
                case "deactivated": .deactivated
                case "desynchronized": .desynchronized
                case "throttled": .throttled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .takendown: "takendown"
            case .suspended: "suspended"
            case .deleted: "deleted"
            case .deactivated: "deactivated"
            case .desynchronized: "desynchronized"
            case .throttled: "throttled"
            case .other(let value): value
            }
        }
    }
}
