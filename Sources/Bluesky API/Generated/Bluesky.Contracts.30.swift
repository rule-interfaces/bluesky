public import Byte
import Coder_Macros
public import Form
import Form_IETF_RFC_4648
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_4648
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Bluesky.API.Com.Atproto {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Space: Space.Interface, Sendable {
        public protocol Interface {
            func applyWrites(_ request: Bluesky.API.Com.Atproto.Space.Request.ApplyWrites) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.ApplyWrites
            func authorizeSpaceSync(_ request: Bluesky.API.Com.Atproto.Space.Request.AuthorizeSpaceSync) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.AuthorizeSpaceSync
            func clearRecords(_ request: Bluesky.API.Com.Atproto.Space.Request.ClearRecords) async throws(Bluesky.Failure) -> JSON
            func confirmRegistration(_ request: Bluesky.API.Com.Atproto.Space.Request.ConfirmRegistration) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.ConfirmRegistration
            func createRecord(_ request: Bluesky.API.Com.Atproto.Space.Request.CreateRecord) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.CreateRecord
            func createSpace(_ request: Bluesky.API.Com.Atproto.Space.Request.CreateSpace) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.CreateSpace
            func deleteRecord(_ request: Bluesky.API.Com.Atproto.Space.Request.DeleteRecord) async throws(Bluesky.Failure) -> JSON
            func deleteSpace(_ request: Bluesky.API.Com.Atproto.Space.Request.DeleteSpace) async throws(Bluesky.Failure)
            func exportSpaceMeta(_ query: Bluesky.API.Com.Atproto.Space.Request.ExportSpaceMetaQuery) async throws(Bluesky.Failure) -> [Byte]
            func getBlob(_ query: Bluesky.API.Com.Atproto.Space.Request.GetBlobQuery) async throws(Bluesky.Failure) -> [Byte]
            func getDelegationToken(_ query: Bluesky.API.Com.Atproto.Space.Request.GetDelegationTokenQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.GetDelegationToken
            func getLatestCommit(_ query: Bluesky.API.Com.Atproto.Space.Request.GetLatestCommitQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.GetLatestCommit
            func getRecord(_ query: Bluesky.API.Com.Atproto.Space.Request.GetRecordQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.GetRecord
            func getRepo(_ query: Bluesky.API.Com.Atproto.Space.Request.GetRepoQuery) async throws(Bluesky.Failure) -> [Byte]
            func getSpace(_ query: Bluesky.API.Com.Atproto.Space.Request.GetSpaceQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.GetSpace
            func importRepo(_ request: [Byte]) async throws(Bluesky.Failure)
            func importSpaceMeta(_ request: [Byte]) async throws(Bluesky.Failure)
            func listBlobs(_ query: Bluesky.API.Com.Atproto.Space.Request.ListBlobsQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.ListBlobs
            func listRecords(_ query: Bluesky.API.Com.Atproto.Space.Request.ListRecordsQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.ListRecords
            func listRepoOps(_ query: Bluesky.API.Com.Atproto.Space.Request.ListRepoOpsQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.ListRepoOps
            func listSpaces(_ query: Bluesky.API.Com.Atproto.Space.Request.ListSpacesQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.ListSpaces
            func listWriters(_ query: Bluesky.API.Com.Atproto.Space.Request.ListWritersQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.ListWriters
            func notifyCredentialsRevoked(_ request: Bluesky.API.Com.Atproto.Space.Request.NotifyCredentialsRevoked) async throws(Bluesky.Failure)
            func notifyRepoUpdate(_ request: Bluesky.API.Com.Atproto.Space.Request.NotifyRepoUpdate) async throws(Bluesky.Failure)
            func notifySpaceUpdate(_ request: Bluesky.API.Com.Atproto.Space.Request.NotifySpaceUpdate) async throws(Bluesky.Failure)
            func putRecord(_ request: Bluesky.API.Com.Atproto.Space.Request.PutRecord) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.PutRecord
            func removeWriter(_ request: Bluesky.API.Com.Atproto.Space.Request.RemoveWriter) async throws(Bluesky.Failure)
            func updateSpace(_ request: Bluesky.API.Com.Atproto.Space.Request.UpdateSpace) async throws(Bluesky.Failure)
        }
    }
}

extension Bluesky.API.Com.Atproto.Space: HTTP.Interface {}

extension Bluesky.API.Com.Atproto.Space.ApplyWrites: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.applyWrites"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Space.Request.ApplyWrites.self)
    }
}

extension Bluesky.API.Com.Atproto.Space.AuthorizeSpaceSync: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.authorizeSpaceSync"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Space.Request.AuthorizeSpaceSync.self)
    }
}

extension Bluesky.API.Com.Atproto.Space.ClearRecords: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.clearRecords"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Space.Request.ClearRecords.self)
    }
}

extension Bluesky.API.Com.Atproto.Space.ConfirmRegistration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.confirmRegistration"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Space.Request.ConfirmRegistration.self)
    }
}

extension Bluesky.API.Com.Atproto.Space.CreateRecord: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.createRecord"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Space.Request.CreateRecord.self)
    }
}

extension Bluesky.API.Com.Atproto.Space.CreateSpace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.createSpace"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Space.Request.CreateSpace.self)
    }
}

extension Bluesky.API.Com.Atproto.Space.DeleteRecord: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.deleteRecord"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Space.Request.DeleteRecord.self)
    }
}

extension Bluesky.API.Com.Atproto.Space.DeleteSpace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.deleteSpace"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Space.Request.DeleteSpace.self)
    }
}

extension Bluesky.API.Com.Atproto.Space.ExportSpaceMeta: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.space.exportSpaceMeta"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.dasl.star"))
        HTTP.Query.form(Bluesky.API.Com.Atproto.Space.Request.ExportSpaceMetaQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Bluesky.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "vnd.dasl.star"), or: Bluesky.Failure.refusal)
    }
}

extension Bluesky.API.Com.Atproto.Space.GetBlob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.space.getBlob"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Space.Request.GetBlobQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Bluesky.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Bluesky.Failure.refusal)
    }
}

extension Bluesky.API.Com.Atproto.Space.GetDelegationToken: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.space.getDelegationToken"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Space.Request.GetDelegationTokenQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Space.GetLatestCommit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.space.getLatestCommit"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Space.Request.GetLatestCommitQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Space.GetRecord: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.space.getRecord"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Space.Request.GetRecordQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Space.GetRepo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.space.getRepo"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.dasl.star"))
        HTTP.Query.form(Bluesky.API.Com.Atproto.Space.Request.GetRepoQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Bluesky.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "vnd.dasl.star"), or: Bluesky.Failure.refusal)
    }
}

extension Bluesky.API.Com.Atproto.Space.GetSpace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.space.getSpace"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Space.Request.GetSpaceQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Space.ImportRepo: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.importRepo"
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "vnd.dasl.star"))
    }
}

extension Bluesky.API.Com.Atproto.Space.ImportSpaceMeta: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.importSpaceMeta"
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "vnd.dasl.star"))
    }
}

extension Bluesky.API.Com.Atproto.Space.ListBlobs: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.space.listBlobs"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Space.Request.ListBlobsQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Space.ListRecords: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.space.listRecords"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Space.Request.ListRecordsQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Space.ListRepoOps: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.space.listRepoOps"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Space.Request.ListRepoOpsQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Space.ListSpaces: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.space.listSpaces"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Space.Request.ListSpacesQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Space.ListWriters: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.space.listWriters"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Space.Request.ListWritersQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Space.NotifyCredentialsRevoked: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.notifyCredentialsRevoked"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Space.Request.NotifyCredentialsRevoked.self)
    }
}

extension Bluesky.API.Com.Atproto.Space.NotifyRepoUpdate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.notifyRepoUpdate"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Space.Request.NotifyRepoUpdate.self)
    }
}

extension Bluesky.API.Com.Atproto.Space.NotifySpaceUpdate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.notifySpaceUpdate"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Space.Request.NotifySpaceUpdate.self)
    }
}

extension Bluesky.API.Com.Atproto.Space.PutRecord: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.putRecord"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Space.Request.PutRecord.self)
    }
}

extension Bluesky.API.Com.Atproto.Space.RemoveWriter: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.removeWriter"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Space.Request.RemoveWriter.self)
    }
}

extension Bluesky.API.Com.Atproto.Space.UpdateSpace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.updateSpace"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Space.Request.UpdateSpace.self)
    }
}

extension Bluesky.API.Com.Atproto.Space {
    public enum Request {}
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyWrites: Hashable, Sendable, JSON.Coded {
        public var space: String
        public var repo: String
        public var writes: [Bluesky.API.Com.Atproto.Space.Request.ApplyWrites.Writes]
        public var validate: Bool?

        public init(space: String, repo: String, writes: [Bluesky.API.Com.Atproto.Space.Request.ApplyWrites.Writes], validate: Bool? = nil) {
            self.space = space
            self.repo = repo
            self.writes = writes
            self.validate = validate
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizeSpaceSync: Hashable, Sendable, JSON.Coded {
        public var space: String
        @Named("credentialKey")
        public var credentialKey: String
        @Named("delegationToken")
        public var delegationToken: String?
        @Named("clientAttestation")
        public var clientAttestation: String?
        public var notify: Bluesky.ComAtprotoSpaceAuthorizeSpaceSyncNotify?

        public init(space: String, credentialKey: String, delegationToken: String? = nil, clientAttestation: String? = nil, notify: Bluesky.ComAtprotoSpaceAuthorizeSpaceSyncNotify? = nil) {
            self.space = space
            self.credentialKey = credentialKey
            self.delegationToken = delegationToken
            self.clientAttestation = clientAttestation
            self.notify = notify
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClearRecords: Hashable, Sendable, JSON.Coded {
        public var space: String
        public var repo: String

        public init(space: String, repo: String) {
            self.space = space
            self.repo = repo
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfirmRegistration: Hashable, Sendable, JSON.Coded {
        public var space: String
        public var token: String
        public var challenge: String

        public init(space: String, token: String, challenge: String) {
            self.space = space
            self.token = token
            self.challenge = challenge
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRecord: Hashable, Sendable, JSON.Coded {
        public var space: String
        public var repo: String
        public var collection: String
        public var record: JSON
        public var rkey: String?
        public var validate: Bool?

        public init(space: String, repo: String, collection: String, record: JSON, rkey: String? = nil, validate: Bool? = nil) {
            self.space = space
            self.repo = repo
            self.collection = collection
            self.record = record
            self.rkey = rkey
            self.validate = validate
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSpace: Hashable, Sendable, JSON.Coded {
        @Named("spaceType")
        public var spaceType: String
        public var policy: Bluesky.API.Com.Atproto.Space.Request.CreateSpace.Policy
        public var skey: String?

        public init(spaceType: String, policy: Bluesky.API.Com.Atproto.Space.Request.CreateSpace.Policy, skey: String? = nil) {
            self.spaceType = spaceType
            self.policy = policy
            self.skey = skey
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteRecord: Hashable, Sendable, JSON.Coded {
        public var space: String
        public var repo: String
        public var collection: String
        public var rkey: String

        public init(space: String, repo: String, collection: String, rkey: String) {
            self.space = space
            self.repo = repo
            self.collection = collection
            self.rkey = rkey
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteSpace: Hashable, Sendable, JSON.Coded {
        public var space: String

        public init(space: String) {
            self.space = space
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ExportSpaceMetaQuery: Hashable, Sendable, Form.Coded {
        public var space: String

        public init(space: String) {
            self.space = space
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetBlobQuery: Hashable, Sendable, Form.Coded {
        public var space: String
        public var repo: String
        public var cid: String

        public init(space: String, repo: String, cid: String) {
            self.space = space
            self.repo = repo
            self.cid = cid
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetDelegationTokenQuery: Hashable, Sendable, Form.Coded {
        public var space: String

        public init(space: String) {
            self.space = space
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetLatestCommitQuery: Hashable, Sendable, Form.Coded {
        public var space: String
        public var repo: String

        public init(space: String, repo: String) {
            self.space = space
            self.repo = repo
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRecordQuery: Hashable, Sendable, Form.Coded {
        public var space: String
        public var repo: String
        public var collection: String
        public var rkey: String

        public init(space: String, repo: String, collection: String, rkey: String) {
            self.space = space
            self.repo = repo
            self.collection = collection
            self.rkey = rkey
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRepoQuery: Hashable, Sendable, Form.Coded {
        public var space: String
        public var repo: String

        public init(space: String, repo: String) {
            self.space = space
            self.repo = repo
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSpaceQuery: Hashable, Sendable, Form.Coded {
        public var space: String

        public init(space: String) {
            self.space = space
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListBlobsQuery: Hashable, Sendable, Form.Coded {
        public var space: String
        public var repo: String
        public var limit: Int64?
        public var cursor: String?

        public init(space: String, repo: String, limit: Int64? = nil, cursor: String? = nil) {
            self.space = space
            self.repo = repo
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListRecordsQuery: Hashable, Sendable, Form.Coded {
        public var space: String
        public var repo: String
        public var collection: String?
        public var limit: Int64?
        public var cursor: String?
        @Named("excludeValues")
        public var excludeValues: Bool?

        public init(space: String, repo: String, collection: String? = nil, limit: Int64? = nil, cursor: String? = nil, excludeValues: Bool? = nil) {
            self.space = space
            self.repo = repo
            self.collection = collection
            self.limit = limit
            self.cursor = cursor
            self.excludeValues = excludeValues
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListRepoOpsQuery: Hashable, Sendable, Form.Coded {
        public var space: String
        public var repo: String
        public var since: String?
        public var limit: Int64?
        public var cursor: String?
        @Named("excludeValues")
        public var excludeValues: Bool?

        public init(space: String, repo: String, since: String? = nil, limit: Int64? = nil, cursor: String? = nil, excludeValues: Bool? = nil) {
            self.space = space
            self.repo = repo
            self.since = since
            self.limit = limit
            self.cursor = cursor
            self.excludeValues = excludeValues
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListSpacesQuery: Hashable, Sendable, Form.Coded {
        @Named("spaceDid")
        public var spaceDid: String?
        @Named("spaceType")
        public var spaceType: String?
        public var limit: Int64?
        public var cursor: String?

        public init(spaceDid: String? = nil, spaceType: String? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.spaceDid = spaceDid
            self.spaceType = spaceType
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListWritersQuery: Hashable, Sendable, Form.Coded {
        public var space: String
        public var limit: Int64?
        public var cursor: String?

        public init(space: String, limit: Int64? = nil, cursor: String? = nil) {
            self.space = space
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotifyCredentialsRevoked: Hashable, Sendable, JSON.Coded {
        public var space: String
        public var credentials: [String]

        public init(space: String, credentials: [String]) {
            self.space = space
            self.credentials = credentials
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotifyRepoUpdate: Hashable, Sendable, JSON.Coded {
        public var space: String
        public var repo: String
        @Named("repoRev")
        public var repoRev: String
        public var data: Bluesky.API.Com.Atproto.Space.Request.NotifyRepoUpdate.Data

        public init(space: String, repo: String, repoRev: String, data: Bluesky.API.Com.Atproto.Space.Request.NotifyRepoUpdate.Data) {
            self.space = space
            self.repo = repo
            self.repoRev = repoRev
            self.data = data
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotifySpaceUpdate: Hashable, Sendable, JSON.Coded {
        public var space: String
        public var token: String
        public var update: Bluesky.API.Com.Atproto.Space.Request.NotifySpaceUpdate.Update

        public init(space: String, token: String, update: Bluesky.API.Com.Atproto.Space.Request.NotifySpaceUpdate.Update) {
            self.space = space
            self.token = token
            self.update = update
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutRecord: Hashable, Sendable, JSON.Coded {
        public var space: String
        public var repo: String
        public var collection: String
        public var rkey: String
        public var record: JSON
        public var validate: Bool?

        public init(space: String, repo: String, collection: String, rkey: String, record: JSON, validate: Bool? = nil) {
            self.space = space
            self.repo = repo
            self.collection = collection
            self.rkey = rkey
            self.record = record
            self.validate = validate
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveWriter: Hashable, Sendable, JSON.Coded {
        public var space: String
        public var repo: String

        public init(space: String, repo: String) {
            self.space = space
            self.repo = repo
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSpace: Hashable, Sendable, JSON.Coded {
        public var space: String
        public var policy: Bluesky.API.Com.Atproto.Space.Request.UpdateSpace.Policy

        public init(space: String, policy: Bluesky.API.Com.Atproto.Space.Request.UpdateSpace.Policy) {
            self.space = space
            self.policy = policy
        }
    }
}

extension Bluesky.API.Com.Atproto.Space {
    public enum Reply {}
}

extension Bluesky.API.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyWrites: Hashable, Sendable, JSON.Coded {
        public var results: [Bluesky.API.Com.Atproto.Space.Reply.ApplyWrites.Results]?

        public init(results: [Bluesky.API.Com.Atproto.Space.Reply.ApplyWrites.Results]? = nil) {
            self.results = results
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizeSpaceSync: Hashable, Sendable, JSON.Coded {
        public var credential: String
        @Named("spaceRev")
        public var spaceRev: String?

        public init(credential: String, spaceRev: String? = nil) {
            self.credential = credential
            self.spaceRev = spaceRev
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfirmRegistration: Hashable, Sendable, JSON.Coded {
        public var challenge: String

        public init(challenge: String) {
            self.challenge = challenge
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRecord: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var cid: String
        @Named("validationStatus")
        public var validationStatus: Bluesky.API.Com.Atproto.Space.Reply.CreateRecord.ValidationStatus?

        public init(uri: String, cid: String, validationStatus: Bluesky.API.Com.Atproto.Space.Reply.CreateRecord.ValidationStatus? = nil) {
            self.uri = uri
            self.cid = cid
            self.validationStatus = validationStatus
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSpace: Hashable, Sendable, JSON.Coded {
        public var space: String

        public init(space: String) {
            self.space = space
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDelegationToken: Hashable, Sendable, JSON.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLatestCommit: Hashable, Sendable, JSON.Coded {
        public var commit: Bluesky.ComAtprotoSpaceDefsCommit

        public init(commit: Bluesky.ComAtprotoSpaceDefsCommit) {
            self.commit = commit
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRecord: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var cid: String
        public var value: JSON

        public init(uri: String, cid: String, value: JSON) {
            self.uri = uri
            self.cid = cid
            self.value = value
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSpace: Hashable, Sendable, JSON.Coded {
        public var space: String
        public var policy: Bluesky.API.Com.Atproto.Space.Reply.GetSpace.Policy

        public init(space: String, policy: Bluesky.API.Com.Atproto.Space.Reply.GetSpace.Policy) {
            self.space = space
            self.policy = policy
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Reply {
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

extension Bluesky.API.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRecords: Hashable, Sendable, JSON.Coded {
        public var records: [Bluesky.ComAtprotoSpaceListRecordsRecord]
        public var cursor: String?

        public init(records: [Bluesky.ComAtprotoSpaceListRecordsRecord], cursor: String? = nil) {
            self.records = records
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRepoOps: Hashable, Sendable, JSON.Coded {
        public var ops: [Bluesky.ComAtprotoSpaceListRepoOpsOpEntry]
        public var commit: Bluesky.ComAtprotoSpaceDefsCommit
        public var cursor: String?

        public init(ops: [Bluesky.ComAtprotoSpaceListRepoOpsOpEntry], commit: Bluesky.ComAtprotoSpaceDefsCommit, cursor: String? = nil) {
            self.ops = ops
            self.commit = commit
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSpaces: Hashable, Sendable, JSON.Coded {
        public var spaces: [Bluesky.ComAtprotoSpaceListSpacesSpaceView]
        public var cursor: String?

        public init(spaces: [Bluesky.ComAtprotoSpaceListSpacesSpaceView], cursor: String? = nil) {
            self.spaces = spaces
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWriters: Hashable, Sendable, JSON.Coded {
        public var repos: [Bluesky.API.Com.Atproto.Space.Reply.ListWriters.Repos]
        public var cursor: String?

        public init(repos: [Bluesky.API.Com.Atproto.Space.Reply.ListWriters.Repos], cursor: String? = nil) {
            self.repos = repos
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutRecord: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var cid: String
        @Named("validationStatus")
        public var validationStatus: Bluesky.API.Com.Atproto.Space.Reply.PutRecord.ValidationStatus?

        public init(uri: String, cid: String, validationStatus: Bluesky.API.Com.Atproto.Space.Reply.PutRecord.ValidationStatus? = nil) {
            self.uri = uri
            self.cid = cid
            self.validationStatus = validationStatus
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request.ApplyWrites {
    public enum Writes: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoSpaceApplyWritesCreate(Bluesky.ComAtprotoSpaceApplyWritesCreate)
        indirect case comAtprotoSpaceApplyWritesUpdate(Bluesky.ComAtprotoSpaceApplyWritesUpdate)
        indirect case comAtprotoSpaceApplyWritesDelete(Bluesky.ComAtprotoSpaceApplyWritesDelete)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("com.atproto.space.applyWrites#update") {
                        return .comAtprotoSpaceApplyWritesUpdate(try Bluesky.ComAtprotoSpaceApplyWritesUpdate.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("com.atproto.space.applyWrites#create") {
                        return .comAtprotoSpaceApplyWritesCreate(try Bluesky.ComAtprotoSpaceApplyWritesCreate.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("com.atproto.space.applyWrites#delete") {
                        return .comAtprotoSpaceApplyWritesDelete(try Bluesky.ComAtprotoSpaceApplyWritesDelete.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .comAtprotoSpaceApplyWritesCreate(let value): try Bluesky.ComAtprotoSpaceApplyWritesCreate.coder.json(value)
                    case .comAtprotoSpaceApplyWritesUpdate(let value): try Bluesky.ComAtprotoSpaceApplyWritesUpdate.coder.json(value)
                    case .comAtprotoSpaceApplyWritesDelete(let value): try Bluesky.ComAtprotoSpaceApplyWritesDelete.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Reply.ApplyWrites {
    public enum Results: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoSpaceApplyWritesCreateResult(Bluesky.ComAtprotoSpaceApplyWritesCreateResult)
        indirect case comAtprotoSpaceApplyWritesUpdateResult(Bluesky.ComAtprotoSpaceApplyWritesUpdateResult)
        indirect case comAtprotoSpaceApplyWritesDeleteResult(Bluesky.ComAtprotoSpaceApplyWritesDeleteResult)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("com.atproto.space.applyWrites#createResult") {
                        return .comAtprotoSpaceApplyWritesCreateResult(try Bluesky.ComAtprotoSpaceApplyWritesCreateResult.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("com.atproto.space.applyWrites#updateResult") {
                        return .comAtprotoSpaceApplyWritesUpdateResult(try Bluesky.ComAtprotoSpaceApplyWritesUpdateResult.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("com.atproto.space.applyWrites#deleteResult") {
                        return .comAtprotoSpaceApplyWritesDeleteResult(try Bluesky.ComAtprotoSpaceApplyWritesDeleteResult.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .comAtprotoSpaceApplyWritesCreateResult(let value): try Bluesky.ComAtprotoSpaceApplyWritesCreateResult.coder.json(value)
                    case .comAtprotoSpaceApplyWritesUpdateResult(let value): try Bluesky.ComAtprotoSpaceApplyWritesUpdateResult.coder.json(value)
                    case .comAtprotoSpaceApplyWritesDeleteResult(let value): try Bluesky.ComAtprotoSpaceApplyWritesDeleteResult.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Reply.CreateRecord {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case valid
        case unknown
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "valid": .valid
                case "unknown": .unknown
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .valid: "valid"
            case .unknown: "unknown"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request.CreateSpace {
    public enum Policy: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoPersonalspacePolicy(Bluesky.ComAtprotoPersonalspacePolicy)
        indirect case comAtprotoMemberspacePolicy(Bluesky.ComAtprotoMemberspacePolicy)
        indirect case comAtprotoManagedspacePolicy(Bluesky.ComAtprotoManagedspacePolicy)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("com.atproto.managedspace.policy") {
                        return .comAtprotoManagedspacePolicy(try Bluesky.ComAtprotoManagedspacePolicy.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("com.atproto.personalspace.policy") {
                        return .comAtprotoPersonalspacePolicy(try Bluesky.ComAtprotoPersonalspacePolicy.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("com.atproto.memberspace.policy") {
                        return .comAtprotoMemberspacePolicy(try Bluesky.ComAtprotoMemberspacePolicy.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .comAtprotoPersonalspacePolicy(let value): try Bluesky.ComAtprotoPersonalspacePolicy.coder.json(value)
                    case .comAtprotoMemberspacePolicy(let value): try Bluesky.ComAtprotoMemberspacePolicy.coder.json(value)
                    case .comAtprotoManagedspacePolicy(let value): try Bluesky.ComAtprotoManagedspacePolicy.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Reply.GetSpace {
    public enum Policy: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoPersonalspacePolicy(Bluesky.ComAtprotoPersonalspacePolicy)
        indirect case comAtprotoMemberspacePolicy(Bluesky.ComAtprotoMemberspacePolicy)
        indirect case comAtprotoManagedspacePolicy(Bluesky.ComAtprotoManagedspacePolicy)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("com.atproto.managedspace.policy") {
                        return .comAtprotoManagedspacePolicy(try Bluesky.ComAtprotoManagedspacePolicy.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("com.atproto.personalspace.policy") {
                        return .comAtprotoPersonalspacePolicy(try Bluesky.ComAtprotoPersonalspacePolicy.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("com.atproto.memberspace.policy") {
                        return .comAtprotoMemberspacePolicy(try Bluesky.ComAtprotoMemberspacePolicy.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .comAtprotoPersonalspacePolicy(let value): try Bluesky.ComAtprotoPersonalspacePolicy.coder.json(value)
                    case .comAtprotoMemberspacePolicy(let value): try Bluesky.ComAtprotoMemberspacePolicy.coder.json(value)
                    case .comAtprotoManagedspacePolicy(let value): try Bluesky.ComAtprotoManagedspacePolicy.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Reply.ListWriters {
    public enum Repos: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoSpaceDefsRepoWrite(Bluesky.ComAtprotoSpaceDefsRepoWrite)
        indirect case comAtprotoSpaceDefsRepoRemoved(Bluesky.ComAtprotoSpaceDefsRepoRemoved)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("com.atproto.space.defs#repoWrite") {
                        return .comAtprotoSpaceDefsRepoWrite(try Bluesky.ComAtprotoSpaceDefsRepoWrite.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("com.atproto.space.defs#repoRemoved") {
                        return .comAtprotoSpaceDefsRepoRemoved(try Bluesky.ComAtprotoSpaceDefsRepoRemoved.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .comAtprotoSpaceDefsRepoWrite(let value): try Bluesky.ComAtprotoSpaceDefsRepoWrite.coder.json(value)
                    case .comAtprotoSpaceDefsRepoRemoved(let value): try Bluesky.ComAtprotoSpaceDefsRepoRemoved.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request.NotifyRepoUpdate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("$bytes")
        public var bytes: IETF.RFC.`4648`.Base64.Bytes

        public init(bytes: IETF.RFC.`4648`.Base64.Bytes) {
            self.bytes = bytes
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request.NotifySpaceUpdate {
    public enum Update: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoSpaceDefsRepoWrite(Bluesky.ComAtprotoSpaceDefsRepoWrite)
        indirect case comAtprotoSpaceDefsRepoRemoved(Bluesky.ComAtprotoSpaceDefsRepoRemoved)
        indirect case comAtprotoSpaceNotifySpaceUpdateSpaceDeleted(Bluesky.ComAtprotoSpaceNotifySpaceUpdateSpaceDeleted)
        indirect case comAtprotoSpaceNotifySpaceUpdateRegistrationExpired(Bluesky.ComAtprotoSpaceNotifySpaceUpdateRegistrationExpired)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("com.atproto.space.defs#repoWrite") {
                        return .comAtprotoSpaceDefsRepoWrite(try Bluesky.ComAtprotoSpaceDefsRepoWrite.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("com.atproto.space.defs#repoRemoved") {
                        return .comAtprotoSpaceDefsRepoRemoved(try Bluesky.ComAtprotoSpaceDefsRepoRemoved.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("com.atproto.space.notifySpaceUpdate#registrationExpired") {
                        return .comAtprotoSpaceNotifySpaceUpdateRegistrationExpired(try Bluesky.ComAtprotoSpaceNotifySpaceUpdateRegistrationExpired.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("com.atproto.space.notifySpaceUpdate#spaceDeleted") {
                        return .comAtprotoSpaceNotifySpaceUpdateSpaceDeleted(try Bluesky.ComAtprotoSpaceNotifySpaceUpdateSpaceDeleted.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .comAtprotoSpaceDefsRepoWrite(let value): try Bluesky.ComAtprotoSpaceDefsRepoWrite.coder.json(value)
                    case .comAtprotoSpaceDefsRepoRemoved(let value): try Bluesky.ComAtprotoSpaceDefsRepoRemoved.coder.json(value)
                    case .comAtprotoSpaceNotifySpaceUpdateSpaceDeleted(let value): try Bluesky.ComAtprotoSpaceNotifySpaceUpdateSpaceDeleted.coder.json(value)
                    case .comAtprotoSpaceNotifySpaceUpdateRegistrationExpired(let value): try Bluesky.ComAtprotoSpaceNotifySpaceUpdateRegistrationExpired.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Reply.PutRecord {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case valid
        case unknown
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "valid": .valid
                case "unknown": .unknown
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .valid: "valid"
            case .unknown: "unknown"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.API.Com.Atproto.Space.Request.UpdateSpace {
    public enum Policy: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoPersonalspacePolicy(Bluesky.ComAtprotoPersonalspacePolicy)
        indirect case comAtprotoMemberspacePolicy(Bluesky.ComAtprotoMemberspacePolicy)
        indirect case comAtprotoManagedspacePolicy(Bluesky.ComAtprotoManagedspacePolicy)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("com.atproto.managedspace.policy") {
                        return .comAtprotoManagedspacePolicy(try Bluesky.ComAtprotoManagedspacePolicy.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("com.atproto.personalspace.policy") {
                        return .comAtprotoPersonalspacePolicy(try Bluesky.ComAtprotoPersonalspacePolicy.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("com.atproto.memberspace.policy") {
                        return .comAtprotoMemberspacePolicy(try Bluesky.ComAtprotoMemberspacePolicy.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .comAtprotoPersonalspacePolicy(let value): try Bluesky.ComAtprotoPersonalspacePolicy.coder.json(value)
                    case .comAtprotoMemberspacePolicy(let value): try Bluesky.ComAtprotoMemberspacePolicy.coder.json(value)
                    case .comAtprotoManagedspacePolicy(let value): try Bluesky.ComAtprotoManagedspacePolicy.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
