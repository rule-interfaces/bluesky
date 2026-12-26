public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_Form
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types
public import Bluesky_Types_1
public import Byte
public import Coder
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
public import W3C_DID
import W3C_DID_Form
import W3C_DID_JSON

extension BlueskyContracts2.Com.Atproto {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sync: Sync.Interface, Sendable {
        public protocol Interface {
            func getBlob(_ query: BlueskyContracts2.Com.Atproto.Sync.Request.GetBlobQuery) async throws(Bluesky.Failure) -> [Byte]
            func getBlocks(_ query: BlueskyContracts2.Com.Atproto.Sync.Request.GetBlocksQuery) async throws(Bluesky.Failure) -> [Byte]
            func getCheckout(_ query: BlueskyContracts2.Com.Atproto.Sync.Request.GetCheckoutQuery) async throws(Bluesky.Failure) -> [Byte]
            func getHead(_ query: BlueskyContracts2.Com.Atproto.Sync.Request.GetHeadQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Sync.Reply.GetHead
            func getHostStatus(_ query: BlueskyContracts2.Com.Atproto.Sync.Request.GetHostStatusQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Sync.Reply.GetHostStatus
            func getLatestCommit(_ query: BlueskyContracts2.Com.Atproto.Sync.Request.GetLatestCommitQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Sync.Reply.GetLatestCommit
            func getRecord(_ query: BlueskyContracts2.Com.Atproto.Sync.Request.GetRecordQuery) async throws(Bluesky.Failure) -> [Byte]
            func getRepo(_ query: BlueskyContracts2.Com.Atproto.Sync.Request.GetRepoQuery) async throws(Bluesky.Failure) -> [Byte]
            func getRepoStatus(_ query: BlueskyContracts2.Com.Atproto.Sync.Request.GetRepoStatusQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Sync.Reply.GetRepoStatus
            func listBlobs(_ query: BlueskyContracts2.Com.Atproto.Sync.Request.ListBlobsQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Sync.Reply.ListBlobs
            func listHosts(_ query: BlueskyContracts2.Com.Atproto.Sync.Request.ListHostsQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Sync.Reply.ListHosts
            func listRepos(_ query: BlueskyContracts2.Com.Atproto.Sync.Request.ListReposQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Sync.Reply.ListRepos
            func listReposByCollection(
                _ query: BlueskyContracts2.Com.Atproto.Sync.Request.ListReposByCollectionQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Sync.Reply.ListReposByCollection
            func notifyOfUpdate(_ request: BlueskyContracts2.Com.Atproto.Sync.Request.NotifyOfUpdate) async throws(Bluesky.Failure)
            func requestCrawl(_ request: BlueskyContracts2.Com.Atproto.Sync.Request.RequestCrawl) async throws(Bluesky.Failure)
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Sync: HTTP.Interface {}

extension BlueskyContracts2.Com.Atproto.Sync.GetBlob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.getBlob"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Sync.Request.GetBlobQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Bluesky.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Bluesky.Failure.refusal)
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.GetBlocks: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.getBlocks"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.ipld.car"))
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Sync.Request.GetBlocksQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Bluesky.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "vnd.ipld.car"), or: Bluesky.Failure.refusal)
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.GetCheckout: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.getCheckout"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.ipld.car"))
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Sync.Request.GetCheckoutQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Bluesky.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "vnd.ipld.car"), or: Bluesky.Failure.refusal)
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.GetHead: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.getHead"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Sync.Request.GetHeadQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.GetHostStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.getHostStatus"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Sync.Request.GetHostStatusQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.GetLatestCommit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.getLatestCommit"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Sync.Request.GetLatestCommitQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.GetRecord: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.getRecord"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.ipld.car"))
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Sync.Request.GetRecordQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Bluesky.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "vnd.ipld.car"), or: Bluesky.Failure.refusal)
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.GetRepo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.getRepo"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.ipld.car"))
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Sync.Request.GetRepoQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Bluesky.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "vnd.ipld.car"), or: Bluesky.Failure.refusal)
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.GetRepoStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.getRepoStatus"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Sync.Request.GetRepoStatusQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.ListBlobs: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.listBlobs"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Sync.Request.ListBlobsQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.ListHosts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.listHosts"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Sync.Request.ListHostsQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.ListRepos: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.listRepos"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Sync.Request.ListReposQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.ListReposByCollection: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.sync.listReposByCollection"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Sync.Request.ListReposByCollectionQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.NotifyOfUpdate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.sync.notifyOfUpdate"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Sync.Request.NotifyOfUpdate.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.RequestCrawl: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.sync.requestCrawl"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Sync.Request.RequestCrawl.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Sync {
    public enum Request {}
}

extension BlueskyContracts2.Com.Atproto.Sync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetBlobQuery: Hashable, Sendable, Form.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>

        public init(did: Coder::Coder.Text<W3C.DID>, cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>) {
            self.did = did
            self.cid = cid
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetBlocksQuery: Hashable, Sendable, Form.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        public var cids: [Coder::Coder.Text<Bluesky.ATProtocol.CID>]

        public init(did: Coder::Coder.Text<W3C.DID>, cids: [Coder::Coder.Text<Bluesky.ATProtocol.CID>]) {
            self.did = did
            self.cids = cids
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetCheckoutQuery: Hashable, Sendable, Form.Coded {
        public var did: Coder::Coder.Text<W3C.DID>

        public init(did: Coder::Coder.Text<W3C.DID>) {
            self.did = did
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetHeadQuery: Hashable, Sendable, Form.Coded {
        public var did: Coder::Coder.Text<W3C.DID>

        public init(did: Coder::Coder.Text<W3C.DID>) {
            self.did = did
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetHostStatusQuery: Hashable, Sendable, Form.Coded {
        public var hostname: String

        public init(hostname: String) {
            self.hostname = hostname
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetLatestCommitQuery: Hashable, Sendable, Form.Coded {
        public var did: Coder::Coder.Text<W3C.DID>

        public init(did: Coder::Coder.Text<W3C.DID>) {
            self.did = did
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRecordQuery: Hashable, Sendable, Form.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        public var collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>
        public var rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>

        public init(did: Coder::Coder.Text<W3C.DID>, collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>, rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>) {
            self.did = did
            self.collection = collection
            self.rkey = rkey
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRepoQuery: Hashable, Sendable, Form.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        public var since: Coder::Coder.Text<Bluesky.ATProtocol.TID>?

        public init(did: Coder::Coder.Text<W3C.DID>, since: Coder::Coder.Text<Bluesky.ATProtocol.TID>? = nil) {
            self.did = did
            self.since = since
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRepoStatusQuery: Hashable, Sendable, Form.Coded {
        public var did: Coder::Coder.Text<W3C.DID>

        public init(did: Coder::Coder.Text<W3C.DID>) {
            self.did = did
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListBlobsQuery: Hashable, Sendable, Form.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        public var since: Coder::Coder.Text<Bluesky.ATProtocol.TID>?
        public var limit: Int64?
        public var cursor: String?

        public init(did: Coder::Coder.Text<W3C.DID>, since: Coder::Coder.Text<Bluesky.ATProtocol.TID>? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.did = did
            self.since = since
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.Request {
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

extension BlueskyContracts2.Com.Atproto.Sync.Request {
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

extension BlueskyContracts2.Com.Atproto.Sync.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListReposByCollectionQuery: Hashable, Sendable, Form.Coded {
        public var collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>
        public var limit: Int64?
        public var cursor: String?

        public init(collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>, limit: Int64? = nil, cursor: String? = nil) {
            self.collection = collection
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotifyOfUpdate: Hashable, Sendable, JSON.Coded {
        public var hostname: String

        public init(hostname: String) {
            self.hostname = hostname
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestCrawl: Hashable, Sendable, JSON.Coded {
        public var hostname: String

        public init(hostname: String) {
            self.hostname = hostname
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Sync {
    public enum Reply {}
}

extension BlueskyContracts2.Com.Atproto.Sync.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetHead: Hashable, Sendable, JSON.Coded {
        public var root: Coder::Coder.Text<Bluesky.ATProtocol.CID>

        public init(root: Coder::Coder.Text<Bluesky.ATProtocol.CID>) {
            self.root = root
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetHostStatus: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var seq: Int64?
        @Named("accountCount")
        public var accountCount: Int64?
        public var status: BlueskyContracts2.Com.Atproto.Sync.Reply.GetHostStatus.Status?

        public init(hostname: String, seq: Int64? = nil, accountCount: Int64? = nil, status: BlueskyContracts2.Com.Atproto.Sync.Reply.GetHostStatus.Status? = nil) {
            self.hostname = hostname
            self.seq = seq
            self.accountCount = accountCount
            self.status = status
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLatestCommit: Hashable, Sendable, JSON.Coded {
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        public var rev: Coder::Coder.Text<Bluesky.ATProtocol.TID>

        public init(cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>, rev: Coder::Coder.Text<Bluesky.ATProtocol.TID>) {
            self.cid = cid
            self.rev = rev
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRepoStatus: Hashable, Sendable, JSON.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        public var active: Bool
        public var status: BlueskyContracts2.Com.Atproto.Sync.Reply.GetRepoStatus.Status?
        public var rev: Coder::Coder.Text<Bluesky.ATProtocol.TID>?

        public init(
            did: Coder::Coder.Text<W3C.DID>,
            active: Bool,
            status: BlueskyContracts2.Com.Atproto.Sync.Reply.GetRepoStatus.Status? = nil,
            rev: Coder::Coder.Text<Bluesky.ATProtocol.TID>? = nil
        ) {
            self.did = did
            self.active = active
            self.status = status
            self.rev = rev
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBlobs: Hashable, Sendable, JSON.Coded {
        public var cids: [Coder::Coder.Text<Bluesky.ATProtocol.CID>]
        public var cursor: String?

        public init(cids: [Coder::Coder.Text<Bluesky.ATProtocol.CID>], cursor: String? = nil) {
            self.cids = cids
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.Reply {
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

extension BlueskyContracts2.Com.Atproto.Sync.Reply {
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

extension BlueskyContracts2.Com.Atproto.Sync.Reply {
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

extension BlueskyContracts2.Com.Atproto.Sync.Reply.GetHostStatus.Status {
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

    public var rawValue: String { description }

    public var description: String {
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

extension BlueskyContracts2.Com.Atproto.Sync.Reply.GetHostStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case idle
        case offline
        case throttled
        case banned
        case other(String)
    }
}

extension BlueskyContracts2.Com.Atproto.Sync.Reply.GetRepoStatus.Status {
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

    public var rawValue: String { description }

    public var description: String {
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

extension BlueskyContracts2.Com.Atproto.Sync.Reply.GetRepoStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case takendown
        case suspended
        case deleted
        case deactivated
        case desynchronized
        case throttled
        case other(String)
    }
}
