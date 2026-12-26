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
public import W3C_DID
import W3C_DID_Form
import W3C_DID_JSON

extension BlueskyContracts2.Com.Atproto {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Space: Space.Interface, Sendable {
        public protocol Interface {
            func applyWrites(_ request: BlueskyContracts2.Com.Atproto.Space.Request.ApplyWrites) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.ApplyWrites
            func authorizeSpaceSync(
                _ request: BlueskyContracts2.Com.Atproto.Space.Request.AuthorizeSpaceSync
            ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.AuthorizeSpaceSync
            func clearRecords(_ request: BlueskyContracts2.Com.Atproto.Space.Request.ClearRecords) async throws(Bluesky.Failure) -> JSON
            func confirmRegistration(
                _ request: BlueskyContracts2.Com.Atproto.Space.Request.ConfirmRegistration
            ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.ConfirmRegistration
            func createRecord(_ request: BlueskyContracts2.Com.Atproto.Space.Request.CreateRecord) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.CreateRecord
            func createSpace(_ request: BlueskyContracts2.Com.Atproto.Space.Request.CreateSpace) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.CreateSpace
            func deleteRecord(_ request: BlueskyContracts2.Com.Atproto.Space.Request.DeleteRecord) async throws(Bluesky.Failure) -> JSON
            func deleteSpace(_ request: BlueskyContracts2.Com.Atproto.Space.Request.DeleteSpace) async throws(Bluesky.Failure)
            func exportSpaceMeta(_ query: BlueskyContracts2.Com.Atproto.Space.Request.ExportSpaceMetaQuery) async throws(Bluesky.Failure) -> [Byte]
            func getBlob(_ query: BlueskyContracts2.Com.Atproto.Space.Request.GetBlobQuery) async throws(Bluesky.Failure) -> [Byte]
            func getDelegationToken(
                _ query: BlueskyContracts2.Com.Atproto.Space.Request.GetDelegationTokenQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.GetDelegationToken
            func getLatestCommit(_ query: BlueskyContracts2.Com.Atproto.Space.Request.GetLatestCommitQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.GetLatestCommit
            func getRecord(_ query: BlueskyContracts2.Com.Atproto.Space.Request.GetRecordQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.GetRecord
            func getRepo(_ query: BlueskyContracts2.Com.Atproto.Space.Request.GetRepoQuery) async throws(Bluesky.Failure) -> [Byte]
            func getSpace(_ query: BlueskyContracts2.Com.Atproto.Space.Request.GetSpaceQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.GetSpace
            func importRepo(_ request: [Byte]) async throws(Bluesky.Failure)
            func importSpaceMeta(_ request: [Byte]) async throws(Bluesky.Failure)
            func listBlobs(_ query: BlueskyContracts2.Com.Atproto.Space.Request.ListBlobsQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.ListBlobs
            func listRecords(_ query: BlueskyContracts2.Com.Atproto.Space.Request.ListRecordsQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.ListRecords
            func listRepoOps(_ query: BlueskyContracts2.Com.Atproto.Space.Request.ListRepoOpsQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.ListRepoOps
            func listSpaces(_ query: BlueskyContracts2.Com.Atproto.Space.Request.ListSpacesQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.ListSpaces
            func listWriters(_ query: BlueskyContracts2.Com.Atproto.Space.Request.ListWritersQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.ListWriters
            func notifyCredentialsRevoked(_ request: BlueskyContracts2.Com.Atproto.Space.Request.NotifyCredentialsRevoked) async throws(Bluesky.Failure)
            func notifyRepoUpdate(_ request: BlueskyContracts2.Com.Atproto.Space.Request.NotifyRepoUpdate) async throws(Bluesky.Failure)
            func notifySpaceUpdate(_ request: BlueskyContracts2.Com.Atproto.Space.Request.NotifySpaceUpdate) async throws(Bluesky.Failure)
            func putRecord(_ request: BlueskyContracts2.Com.Atproto.Space.Request.PutRecord) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.PutRecord
            func removeWriter(_ request: BlueskyContracts2.Com.Atproto.Space.Request.RemoveWriter) async throws(Bluesky.Failure)
            func updateSpace(_ request: BlueskyContracts2.Com.Atproto.Space.Request.UpdateSpace) async throws(Bluesky.Failure)
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space: HTTP.Interface {}

extension BlueskyContracts2.Com.Atproto.Space.ApplyWrites: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.applyWrites"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Space.Request.ApplyWrites.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.AuthorizeSpaceSync: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.authorizeSpaceSync"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Space.Request.AuthorizeSpaceSync.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.ClearRecords: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.clearRecords"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Space.Request.ClearRecords.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.ConfirmRegistration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.confirmRegistration"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Space.Request.ConfirmRegistration.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.CreateRecord: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.createRecord"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Space.Request.CreateRecord.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.CreateSpace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.createSpace"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Space.Request.CreateSpace.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.DeleteRecord: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.deleteRecord"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Space.Request.DeleteRecord.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.DeleteSpace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.deleteSpace"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Space.Request.DeleteSpace.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.ExportSpaceMeta: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.space.exportSpaceMeta"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.dasl.star"))
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Space.Request.ExportSpaceMetaQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Bluesky.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "vnd.dasl.star"), or: Bluesky.Failure.refusal)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.GetBlob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.space.getBlob"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Space.Request.GetBlobQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Bluesky.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Bluesky.Failure.refusal)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.GetDelegationToken: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.space.getDelegationToken"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Space.Request.GetDelegationTokenQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.GetLatestCommit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.space.getLatestCommit"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Space.Request.GetLatestCommitQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.GetRecord: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.space.getRecord"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Space.Request.GetRecordQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.GetRepo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.space.getRepo"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.dasl.star"))
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Space.Request.GetRepoQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Bluesky.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "vnd.dasl.star"), or: Bluesky.Failure.refusal)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.GetSpace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.space.getSpace"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Space.Request.GetSpaceQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.ImportRepo: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.importRepo"
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "vnd.dasl.star"))
    }
}

extension BlueskyContracts2.Com.Atproto.Space.ImportSpaceMeta: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.importSpaceMeta"
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "vnd.dasl.star"))
    }
}

extension BlueskyContracts2.Com.Atproto.Space.ListBlobs: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.space.listBlobs"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Space.Request.ListBlobsQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.ListRecords: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.space.listRecords"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Space.Request.ListRecordsQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.ListRepoOps: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.space.listRepoOps"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Space.Request.ListRepoOpsQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.ListSpaces: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.space.listSpaces"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Space.Request.ListSpacesQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.ListWriters: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.space.listWriters"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Space.Request.ListWritersQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.NotifyCredentialsRevoked: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.notifyCredentialsRevoked"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Space.Request.NotifyCredentialsRevoked.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.NotifyRepoUpdate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.notifyRepoUpdate"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Space.Request.NotifyRepoUpdate.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.NotifySpaceUpdate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.notifySpaceUpdate"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Space.Request.NotifySpaceUpdate.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.PutRecord: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.putRecord"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Space.Request.PutRecord.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.RemoveWriter: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.removeWriter"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Space.Request.RemoveWriter.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.UpdateSpace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.space.updateSpace"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Space.Request.UpdateSpace.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Space {
    public enum Request {}
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyWrites: Hashable, Sendable, JSON.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var repo: Coder::Coder.Text<W3C.DID>
        public var writes: [BlueskyContracts2.Com.Atproto.Space.Request.ApplyWrites.Writes]
        public var validate: Bool?

        public init(
            space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
            repo: Coder::Coder.Text<W3C.DID>,
            writes: [BlueskyContracts2.Com.Atproto.Space.Request.ApplyWrites.Writes],
            validate: Bool? = nil
        ) {
            self.space = space
            self.repo = repo
            self.writes = writes
            self.validate = validate
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizeSpaceSync: Hashable, Sendable, JSON.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        @Named("credentialKey")
        public var credentialKey: String
        @Named("delegationToken")
        public var delegationToken: String?
        @Named("clientAttestation")
        public var clientAttestation: String?
        public var notify: Bluesky.ComAtprotoSpaceAuthorizeSpaceSyncNotify?

        public init(
            space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
            credentialKey: String,
            delegationToken: String? = nil,
            clientAttestation: String? = nil,
            notify: Bluesky.ComAtprotoSpaceAuthorizeSpaceSyncNotify? = nil
        ) {
            self.space = space
            self.credentialKey = credentialKey
            self.delegationToken = delegationToken
            self.clientAttestation = clientAttestation
            self.notify = notify
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClearRecords: Hashable, Sendable, JSON.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var repo: Coder::Coder.Text<W3C.DID>

        public init(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>, repo: Coder::Coder.Text<W3C.DID>) {
            self.space = space
            self.repo = repo
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfirmRegistration: Hashable, Sendable, JSON.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var token: String
        public var challenge: String

        public init(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>, token: String, challenge: String) {
            self.space = space
            self.token = token
            self.challenge = challenge
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRecord: Hashable, Sendable, JSON.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var repo: Coder::Coder.Text<W3C.DID>
        public var collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>
        public var record: JSON
        public var rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>?
        public var validate: Bool?

        public init(
            space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
            repo: Coder::Coder.Text<W3C.DID>,
            collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
            record: JSON,
            rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>? = nil,
            validate: Bool? = nil
        ) {
            self.space = space
            self.repo = repo
            self.collection = collection
            self.record = record
            self.rkey = rkey
            self.validate = validate
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSpace: Hashable, Sendable, JSON.Coded {
        @Named("spaceType")
        public var spaceType: Coder::Coder.Text<Bluesky.ATProtocol.NSID>
        public var policy: BlueskyContracts2.Com.Atproto.Space.Request.CreateSpace.Policy
        public var skey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>?

        public init(
            spaceType: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
            policy: BlueskyContracts2.Com.Atproto.Space.Request.CreateSpace.Policy,
            skey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>? = nil
        ) {
            self.spaceType = spaceType
            self.policy = policy
            self.skey = skey
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteRecord: Hashable, Sendable, JSON.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var repo: Coder::Coder.Text<W3C.DID>
        public var collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>
        public var rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>

        public init(
            space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
            repo: Coder::Coder.Text<W3C.DID>,
            collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
            rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>
        ) {
            self.space = space
            self.repo = repo
            self.collection = collection
            self.rkey = rkey
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteSpace: Hashable, Sendable, JSON.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>

        public init(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>) {
            self.space = space
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ExportSpaceMetaQuery: Hashable, Sendable, Form.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>

        public init(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>) {
            self.space = space
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetBlobQuery: Hashable, Sendable, Form.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var repo: Coder::Coder.Text<W3C.DID>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>

        public init(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>, repo: Coder::Coder.Text<W3C.DID>, cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>) {
            self.space = space
            self.repo = repo
            self.cid = cid
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetDelegationTokenQuery: Hashable, Sendable, Form.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>

        public init(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>) {
            self.space = space
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetLatestCommitQuery: Hashable, Sendable, Form.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var repo: Coder::Coder.Text<W3C.DID>

        public init(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>, repo: Coder::Coder.Text<W3C.DID>) {
            self.space = space
            self.repo = repo
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRecordQuery: Hashable, Sendable, Form.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var repo: Coder::Coder.Text<W3C.DID>
        public var collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>
        public var rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>

        public init(
            space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
            repo: Coder::Coder.Text<W3C.DID>,
            collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
            rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>
        ) {
            self.space = space
            self.repo = repo
            self.collection = collection
            self.rkey = rkey
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRepoQuery: Hashable, Sendable, Form.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var repo: Coder::Coder.Text<W3C.DID>

        public init(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>, repo: Coder::Coder.Text<W3C.DID>) {
            self.space = space
            self.repo = repo
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSpaceQuery: Hashable, Sendable, Form.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>

        public init(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>) {
            self.space = space
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListBlobsQuery: Hashable, Sendable, Form.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var repo: Coder::Coder.Text<W3C.DID>
        public var limit: Int64?
        public var cursor: String?

        public init(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>, repo: Coder::Coder.Text<W3C.DID>, limit: Int64? = nil, cursor: String? = nil) {
            self.space = space
            self.repo = repo
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListRecordsQuery: Hashable, Sendable, Form.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var repo: Coder::Coder.Text<W3C.DID>
        public var collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>?
        public var limit: Int64?
        public var cursor: String?
        @Named("excludeValues")
        public var excludeValues: Bool?

        public init(
            space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
            repo: Coder::Coder.Text<W3C.DID>,
            collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>? = nil,
            limit: Int64? = nil,
            cursor: String? = nil,
            excludeValues: Bool? = nil
        ) {
            self.space = space
            self.repo = repo
            self.collection = collection
            self.limit = limit
            self.cursor = cursor
            self.excludeValues = excludeValues
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListRepoOpsQuery: Hashable, Sendable, Form.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var repo: Coder::Coder.Text<W3C.DID>
        public var since: Coder::Coder.Text<Bluesky.ATProtocol.TID>?
        public var limit: Int64?
        public var cursor: String?
        @Named("excludeValues")
        public var excludeValues: Bool?

        public init(
            space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
            repo: Coder::Coder.Text<W3C.DID>,
            since: Coder::Coder.Text<Bluesky.ATProtocol.TID>? = nil,
            limit: Int64? = nil,
            cursor: String? = nil,
            excludeValues: Bool? = nil
        ) {
            self.space = space
            self.repo = repo
            self.since = since
            self.limit = limit
            self.cursor = cursor
            self.excludeValues = excludeValues
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListSpacesQuery: Hashable, Sendable, Form.Coded {
        @Named("spaceDid")
        public var spaceDid: Coder::Coder.Text<W3C.DID>?
        @Named("spaceType")
        public var spaceType: Coder::Coder.Text<Bluesky.ATProtocol.NSID>?
        public var limit: Int64?
        public var cursor: String?

        public init(spaceDid: Coder::Coder.Text<W3C.DID>? = nil, spaceType: Coder::Coder.Text<Bluesky.ATProtocol.NSID>? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.spaceDid = spaceDid
            self.spaceType = spaceType
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListWritersQuery: Hashable, Sendable, Form.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var limit: Int64?
        public var cursor: String?

        public init(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>, limit: Int64? = nil, cursor: String? = nil) {
            self.space = space
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotifyCredentialsRevoked: Hashable, Sendable, JSON.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var credentials: [String]

        public init(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>, credentials: [String]) {
            self.space = space
            self.credentials = credentials
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotifyRepoUpdate: Hashable, Sendable, JSON.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var repo: Coder::Coder.Text<W3C.DID>
        @Named("repoRev")
        public var repoRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>
        public var data: BlueskyContracts2.Com.Atproto.Space.Request.NotifyRepoUpdate.Data

        public init(
            space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
            repo: Coder::Coder.Text<W3C.DID>,
            repoRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>,
            data: BlueskyContracts2.Com.Atproto.Space.Request.NotifyRepoUpdate.Data
        ) {
            self.space = space
            self.repo = repo
            self.repoRev = repoRev
            self.data = data
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotifySpaceUpdate: Hashable, Sendable, JSON.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var token: String
        public var update: BlueskyContracts2.Com.Atproto.Space.Request.NotifySpaceUpdate.Update

        public init(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>, token: String, update: BlueskyContracts2.Com.Atproto.Space.Request.NotifySpaceUpdate.Update) {
            self.space = space
            self.token = token
            self.update = update
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutRecord: Hashable, Sendable, JSON.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var repo: Coder::Coder.Text<W3C.DID>
        public var collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>
        public var rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>
        public var record: JSON
        public var validate: Bool?

        public init(
            space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
            repo: Coder::Coder.Text<W3C.DID>,
            collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
            rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>,
            record: JSON,
            validate: Bool? = nil
        ) {
            self.space = space
            self.repo = repo
            self.collection = collection
            self.rkey = rkey
            self.record = record
            self.validate = validate
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveWriter: Hashable, Sendable, JSON.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var repo: Coder::Coder.Text<W3C.DID>

        public init(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>, repo: Coder::Coder.Text<W3C.DID>) {
            self.space = space
            self.repo = repo
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSpace: Hashable, Sendable, JSON.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var policy: BlueskyContracts2.Com.Atproto.Space.Request.UpdateSpace.Policy

        public init(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>, policy: BlueskyContracts2.Com.Atproto.Space.Request.UpdateSpace.Policy) {
            self.space = space
            self.policy = policy
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space {
    public enum Reply {}
}

extension BlueskyContracts2.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyWrites: Hashable, Sendable, JSON.Coded {
        public var results: [BlueskyContracts2.Com.Atproto.Space.Reply.ApplyWrites.Results]?

        public init(results: [BlueskyContracts2.Com.Atproto.Space.Reply.ApplyWrites.Results]? = nil) {
            self.results = results
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizeSpaceSync: Hashable, Sendable, JSON.Coded {
        public var credential: String
        @Named("spaceRev")
        public var spaceRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>?

        public init(credential: String, spaceRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>? = nil) {
            self.credential = credential
            self.spaceRev = spaceRev
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfirmRegistration: Hashable, Sendable, JSON.Coded {
        public var challenge: String

        public init(challenge: String) {
            self.challenge = challenge
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRecord: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        @Named("validationStatus")
        public var validationStatus: BlueskyContracts2.Com.Atproto.Space.Reply.CreateRecord.ValidationStatus?

        public init(
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            validationStatus: BlueskyContracts2.Com.Atproto.Space.Reply.CreateRecord.ValidationStatus? = nil
        ) {
            self.uri = uri
            self.cid = cid
            self.validationStatus = validationStatus
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSpace: Hashable, Sendable, JSON.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>

        public init(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>) {
            self.space = space
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDelegationToken: Hashable, Sendable, JSON.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLatestCommit: Hashable, Sendable, JSON.Coded {
        public var commit: Bluesky.ComAtprotoSpaceDefsCommit

        public init(commit: Bluesky.ComAtprotoSpaceDefsCommit) {
            self.commit = commit
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRecord: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        public var value: JSON

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>, value: JSON) {
            self.uri = uri
            self.cid = cid
            self.value = value
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSpace: Hashable, Sendable, JSON.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var policy: BlueskyContracts2.Com.Atproto.Space.Reply.GetSpace.Policy

        public init(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>, policy: BlueskyContracts2.Com.Atproto.Space.Reply.GetSpace.Policy) {
            self.space = space
            self.policy = policy
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Reply {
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

extension BlueskyContracts2.Com.Atproto.Space.Reply {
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

extension BlueskyContracts2.Com.Atproto.Space.Reply {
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

extension BlueskyContracts2.Com.Atproto.Space.Reply {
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

extension BlueskyContracts2.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWriters: Hashable, Sendable, JSON.Coded {
        public var repos: [BlueskyContracts2.Com.Atproto.Space.Reply.ListWriters.Repos]
        public var cursor: String?

        public init(repos: [BlueskyContracts2.Com.Atproto.Space.Reply.ListWriters.Repos], cursor: String? = nil) {
            self.repos = repos
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutRecord: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        @Named("validationStatus")
        public var validationStatus: BlueskyContracts2.Com.Atproto.Space.Reply.PutRecord.ValidationStatus?

        public init(
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            validationStatus: BlueskyContracts2.Com.Atproto.Space.Reply.PutRecord.ValidationStatus? = nil
        ) {
            self.uri = uri
            self.cid = cid
            self.validationStatus = validationStatus
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request.ApplyWrites.Writes {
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

extension BlueskyContracts2.Com.Atproto.Space.Request.ApplyWrites {
    public enum Writes: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoSpaceApplyWritesCreate(Bluesky.ComAtprotoSpaceApplyWritesCreate)
        indirect case comAtprotoSpaceApplyWritesUpdate(Bluesky.ComAtprotoSpaceApplyWritesUpdate)
        indirect case comAtprotoSpaceApplyWritesDelete(Bluesky.ComAtprotoSpaceApplyWritesDelete)
        case other(JSON)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Reply.ApplyWrites.Results {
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

extension BlueskyContracts2.Com.Atproto.Space.Reply.ApplyWrites {
    public enum Results: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoSpaceApplyWritesCreateResult(Bluesky.ComAtprotoSpaceApplyWritesCreateResult)
        indirect case comAtprotoSpaceApplyWritesUpdateResult(Bluesky.ComAtprotoSpaceApplyWritesUpdateResult)
        indirect case comAtprotoSpaceApplyWritesDeleteResult(Bluesky.ComAtprotoSpaceApplyWritesDeleteResult)
        case other(JSON)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Reply.CreateRecord.ValidationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "valid": .valid
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valid: "valid"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Reply.CreateRecord {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case unknown
        case other(String)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request.CreateSpace.Policy {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("com.atproto.managedspace.policy") {
                    return .comAtprotoManagedspacePolicy(try Bluesky.ComAtprotoManagedspacePolicy.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("com.atproto.personalspace.policy") {
                    return .comAtprotoPersonalspacePolicy(try Bluesky.ComAtprotoPersonalspacePolicy.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("com.atproto.memberspace.policy") { return .comAtprotoMemberspacePolicy(try Bluesky.ComAtprotoMemberspacePolicy.coder.parse(json: json)) }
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

extension BlueskyContracts2.Com.Atproto.Space.Request.CreateSpace {
    public enum Policy: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoPersonalspacePolicy(Bluesky.ComAtprotoPersonalspacePolicy)
        indirect case comAtprotoMemberspacePolicy(Bluesky.ComAtprotoMemberspacePolicy)
        indirect case comAtprotoManagedspacePolicy(Bluesky.ComAtprotoManagedspacePolicy)
        case other(JSON)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Reply.GetSpace.Policy {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("com.atproto.managedspace.policy") {
                    return .comAtprotoManagedspacePolicy(try Bluesky.ComAtprotoManagedspacePolicy.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("com.atproto.personalspace.policy") {
                    return .comAtprotoPersonalspacePolicy(try Bluesky.ComAtprotoPersonalspacePolicy.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("com.atproto.memberspace.policy") { return .comAtprotoMemberspacePolicy(try Bluesky.ComAtprotoMemberspacePolicy.coder.parse(json: json)) }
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

extension BlueskyContracts2.Com.Atproto.Space.Reply.GetSpace {
    public enum Policy: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoPersonalspacePolicy(Bluesky.ComAtprotoPersonalspacePolicy)
        indirect case comAtprotoMemberspacePolicy(Bluesky.ComAtprotoMemberspacePolicy)
        indirect case comAtprotoManagedspacePolicy(Bluesky.ComAtprotoManagedspacePolicy)
        case other(JSON)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Reply.ListWriters.Repos {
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

extension BlueskyContracts2.Com.Atproto.Space.Reply.ListWriters {
    public enum Repos: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoSpaceDefsRepoWrite(Bluesky.ComAtprotoSpaceDefsRepoWrite)
        indirect case comAtprotoSpaceDefsRepoRemoved(Bluesky.ComAtprotoSpaceDefsRepoRemoved)
        case other(JSON)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request.NotifyRepoUpdate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("$bytes")
        public var bytes: IETF.RFC.`4648`.Base64.Bytes

        public init(bytes: IETF.RFC.`4648`.Base64.Bytes) {
            self.bytes = bytes
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request.NotifySpaceUpdate.Update {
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

extension BlueskyContracts2.Com.Atproto.Space.Request.NotifySpaceUpdate {
    public enum Update: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoSpaceDefsRepoWrite(Bluesky.ComAtprotoSpaceDefsRepoWrite)
        indirect case comAtprotoSpaceDefsRepoRemoved(Bluesky.ComAtprotoSpaceDefsRepoRemoved)
        indirect case comAtprotoSpaceNotifySpaceUpdateSpaceDeleted(Bluesky.ComAtprotoSpaceNotifySpaceUpdateSpaceDeleted)
        indirect case comAtprotoSpaceNotifySpaceUpdateRegistrationExpired(Bluesky.ComAtprotoSpaceNotifySpaceUpdateRegistrationExpired)
        case other(JSON)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Reply.PutRecord.ValidationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "valid": .valid
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valid: "valid"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Reply.PutRecord {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case unknown
        case other(String)
    }
}

extension BlueskyContracts2.Com.Atproto.Space.Request.UpdateSpace.Policy {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("com.atproto.managedspace.policy") {
                    return .comAtprotoManagedspacePolicy(try Bluesky.ComAtprotoManagedspacePolicy.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("com.atproto.personalspace.policy") {
                    return .comAtprotoPersonalspacePolicy(try Bluesky.ComAtprotoPersonalspacePolicy.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("com.atproto.memberspace.policy") { return .comAtprotoMemberspacePolicy(try Bluesky.ComAtprotoMemberspacePolicy.coder.parse(json: json)) }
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

extension BlueskyContracts2.Com.Atproto.Space.Request.UpdateSpace {
    public enum Policy: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoPersonalspacePolicy(Bluesky.ComAtprotoPersonalspacePolicy)
        indirect case comAtprotoMemberspacePolicy(Bluesky.ComAtprotoMemberspacePolicy)
        indirect case comAtprotoManagedspacePolicy(Bluesky.ComAtprotoManagedspacePolicy)
        case other(JSON)
    }
}
