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
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_Form
import W3C_DID_JSON

extension BlueskyContracts2.Com.Atproto {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repo: Repo.Interface, Sendable {
        public protocol Interface {
            func applyWrites(_ request: BlueskyContracts2.Com.Atproto.Repo.Request.ApplyWrites) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Repo.Reply.ApplyWrites
            func createRecord(_ request: BlueskyContracts2.Com.Atproto.Repo.Request.CreateRecord) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Repo.Reply.CreateRecord
            func deleteRecord(_ request: BlueskyContracts2.Com.Atproto.Repo.Request.DeleteRecord) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Repo.Reply.DeleteRecord
            func describeRepo(_ query: BlueskyContracts2.Com.Atproto.Repo.Request.DescribeRepoQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Repo.Reply.DescribeRepo
            func getRecord(_ query: BlueskyContracts2.Com.Atproto.Repo.Request.GetRecordQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Repo.Reply.GetRecord
            func importRepo(_ request: [Byte]) async throws(Bluesky.Failure)
            func listMissingBlobs(_ query: BlueskyContracts2.Com.Atproto.Repo.Request.ListMissingBlobsQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Repo.Reply.ListMissingBlobs
            func listRecords(_ query: BlueskyContracts2.Com.Atproto.Repo.Request.ListRecordsQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Repo.Reply.ListRecords
            func putRecord(_ request: BlueskyContracts2.Com.Atproto.Repo.Request.PutRecord) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Repo.Reply.PutRecord
            func uploadBlob(_ request: [Byte]) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Repo.Reply.UploadBlob
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Repo: HTTP.Interface {}

extension BlueskyContracts2.Com.Atproto.Repo.ApplyWrites: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.repo.applyWrites"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Repo.Request.ApplyWrites.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.CreateRecord: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.repo.createRecord"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Repo.Request.CreateRecord.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.DeleteRecord: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.repo.deleteRecord"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Repo.Request.DeleteRecord.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.DescribeRepo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.repo.describeRepo"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Repo.Request.DescribeRepoQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.GetRecord: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.repo.getRecord"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Repo.Request.GetRecordQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.ImportRepo: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.repo.importRepo"
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "vnd.ipld.car"))
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.ListMissingBlobs: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.repo.listMissingBlobs"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Repo.Request.ListMissingBlobsQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.ListRecords: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.repo.listRecords"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Repo.Request.ListRecordsQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.PutRecord: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.repo.putRecord"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Repo.Request.PutRecord.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.UploadBlob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.repo.uploadBlob"
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension BlueskyContracts2.Com.Atproto.Repo {
    public enum Request {}
}

extension BlueskyContracts2.Com.Atproto.Repo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyWrites: Hashable, Sendable, JSON.Coded {
        public var repo: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>
        public var writes: [BlueskyContracts2.Com.Atproto.Repo.Request.ApplyWrites.Writes]
        public var validate: Bool?
        @Named("swapCommit")
        public var swapCommit: Coder::Coder.Text<Bluesky.ATProtocol.CID>?

        public init(
            repo: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>,
            writes: [BlueskyContracts2.Com.Atproto.Repo.Request.ApplyWrites.Writes],
            validate: Bool? = nil,
            swapCommit: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil
        ) {
            self.repo = repo
            self.writes = writes
            self.validate = validate
            self.swapCommit = swapCommit
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRecord: Hashable, Sendable, JSON.Coded {
        public var repo: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>
        public var collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>
        public var record: JSON
        public var rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>?
        public var validate: Bool?
        @Named("swapCommit")
        public var swapCommit: Coder::Coder.Text<Bluesky.ATProtocol.CID>?

        public init(
            repo: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>,
            collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
            record: JSON,
            rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>? = nil,
            validate: Bool? = nil,
            swapCommit: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil
        ) {
            self.repo = repo
            self.collection = collection
            self.record = record
            self.rkey = rkey
            self.validate = validate
            self.swapCommit = swapCommit
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteRecord: Hashable, Sendable, JSON.Coded {
        public var repo: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>
        public var collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>
        public var rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>
        @Named("swapRecord")
        public var swapRecord: Coder::Coder.Text<Bluesky.ATProtocol.CID>?
        @Named("swapCommit")
        public var swapCommit: Coder::Coder.Text<Bluesky.ATProtocol.CID>?

        public init(
            repo: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>,
            collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
            rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>,
            swapRecord: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil,
            swapCommit: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil
        ) {
            self.repo = repo
            self.collection = collection
            self.rkey = rkey
            self.swapRecord = swapRecord
            self.swapCommit = swapCommit
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DescribeRepoQuery: Hashable, Sendable, Form.Coded {
        public var repo: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>

        public init(repo: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>) {
            self.repo = repo
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRecordQuery: Hashable, Sendable, Form.Coded {
        public var repo: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>
        public var collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>
        public var rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>?

        public init(
            repo: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>,
            collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
            rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil
        ) {
            self.repo = repo
            self.collection = collection
            self.rkey = rkey
            self.cid = cid
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListMissingBlobsQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListRecordsQuery: Hashable, Sendable, Form.Coded {
        public var repo: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>
        public var collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>
        public var limit: Int64?
        public var cursor: String?
        public var reverse: Bool?

        public init(repo: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>, collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>, limit: Int64? = nil, cursor: String? = nil, reverse: Bool? = nil) {
            self.repo = repo
            self.collection = collection
            self.limit = limit
            self.cursor = cursor
            self.reverse = reverse
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutRecord: Hashable, Sendable, JSON.Coded {
        public var repo: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>
        public var collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>
        public var rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>
        public var record: JSON
        public var validate: Bool?
        @Named("swapRecord")
        public var swapRecord: Coder::Coder.Text<Bluesky.ATProtocol.CID>?
        @Named("swapCommit")
        public var swapCommit: Coder::Coder.Text<Bluesky.ATProtocol.CID>?

        public init(
            repo: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>,
            collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
            rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>,
            record: JSON,
            validate: Bool? = nil,
            swapRecord: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil,
            swapCommit: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil
        ) {
            self.repo = repo
            self.collection = collection
            self.rkey = rkey
            self.record = record
            self.validate = validate
            self.swapRecord = swapRecord
            self.swapCommit = swapCommit
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Repo {
    public enum Reply {}
}

extension BlueskyContracts2.Com.Atproto.Repo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyWrites: Hashable, Sendable, JSON.Coded {
        public var commit: Bluesky.ComAtprotoRepoDefsCommitMeta?
        public var results: [BlueskyContracts2.Com.Atproto.Repo.Reply.ApplyWrites.Results]?

        public init(commit: Bluesky.ComAtprotoRepoDefsCommitMeta? = nil, results: [BlueskyContracts2.Com.Atproto.Repo.Reply.ApplyWrites.Results]? = nil) {
            self.commit = commit
            self.results = results
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRecord: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        public var commit: Bluesky.ComAtprotoRepoDefsCommitMeta?
        @Named("validationStatus")
        public var validationStatus: BlueskyContracts2.Com.Atproto.Repo.Reply.CreateRecord.ValidationStatus?

        public init(
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            commit: Bluesky.ComAtprotoRepoDefsCommitMeta? = nil,
            validationStatus: BlueskyContracts2.Com.Atproto.Repo.Reply.CreateRecord.ValidationStatus? = nil
        ) {
            self.uri = uri
            self.cid = cid
            self.commit = commit
            self.validationStatus = validationStatus
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteRecord: Hashable, Sendable, JSON.Coded {
        public var commit: Bluesky.ComAtprotoRepoDefsCommitMeta?

        public init(commit: Bluesky.ComAtprotoRepoDefsCommitMeta? = nil) {
            self.commit = commit
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeRepo: Hashable, Sendable, JSON.Coded {
        public var handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>
        public var did: Coder::Coder.Text<W3C.DID>
        @Named("didDoc")
        public var didDoc: JSON
        public var collections: [Coder::Coder.Text<Bluesky.ATProtocol.NSID>]
        @Named("handleIsCorrect")
        public var handleIsCorrect: Bool

        public init(
            handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>,
            did: Coder::Coder.Text<W3C.DID>,
            didDoc: JSON,
            collections: [Coder::Coder.Text<Bluesky.ATProtocol.NSID>],
            handleIsCorrect: Bool
        ) {
            self.handle = handle
            self.did = did
            self.didDoc = didDoc
            self.collections = collections
            self.handleIsCorrect = handleIsCorrect
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRecord: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var value: JSON
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>?

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, value: JSON, cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil) {
            self.uri = uri
            self.value = value
            self.cid = cid
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMissingBlobs: Hashable, Sendable, JSON.Coded {
        public var blobs: [Bluesky.ComAtprotoRepoListMissingBlobsRecordBlob]
        public var cursor: String?

        public init(blobs: [Bluesky.ComAtprotoRepoListMissingBlobsRecordBlob], cursor: String? = nil) {
            self.blobs = blobs
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRecords: Hashable, Sendable, JSON.Coded {
        public var records: [Bluesky.ComAtprotoRepoListRecordsRecord]
        public var cursor: String?

        public init(records: [Bluesky.ComAtprotoRepoListRecordsRecord], cursor: String? = nil) {
            self.records = records
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutRecord: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        public var commit: Bluesky.ComAtprotoRepoDefsCommitMeta?
        @Named("validationStatus")
        public var validationStatus: BlueskyContracts2.Com.Atproto.Repo.Reply.PutRecord.ValidationStatus?

        public init(
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            commit: Bluesky.ComAtprotoRepoDefsCommitMeta? = nil,
            validationStatus: BlueskyContracts2.Com.Atproto.Repo.Reply.PutRecord.ValidationStatus? = nil
        ) {
            self.uri = uri
            self.cid = cid
            self.commit = commit
            self.validationStatus = validationStatus
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadBlob: Hashable, Sendable, JSON.Coded {
        public var blob: Bluesky.Blob

        public init(blob: Bluesky.Blob) {
            self.blob = blob
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.Request.ApplyWrites.Writes {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("com.atproto.repo.applyWrites#update") {
                    return .comAtprotoRepoApplyWritesUpdate(try Bluesky.ComAtprotoRepoApplyWritesUpdate.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("com.atproto.repo.applyWrites#create") {
                    return .comAtprotoRepoApplyWritesCreate(try Bluesky.ComAtprotoRepoApplyWritesCreate.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("com.atproto.repo.applyWrites#delete") {
                    return .comAtprotoRepoApplyWritesDelete(try Bluesky.ComAtprotoRepoApplyWritesDelete.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .comAtprotoRepoApplyWritesCreate(let value): try Bluesky.ComAtprotoRepoApplyWritesCreate.coder.json(value)
                case .comAtprotoRepoApplyWritesUpdate(let value): try Bluesky.ComAtprotoRepoApplyWritesUpdate.coder.json(value)
                case .comAtprotoRepoApplyWritesDelete(let value): try Bluesky.ComAtprotoRepoApplyWritesDelete.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.Request.ApplyWrites {
    public enum Writes: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoRepoApplyWritesCreate(Bluesky.ComAtprotoRepoApplyWritesCreate)
        indirect case comAtprotoRepoApplyWritesUpdate(Bluesky.ComAtprotoRepoApplyWritesUpdate)
        indirect case comAtprotoRepoApplyWritesDelete(Bluesky.ComAtprotoRepoApplyWritesDelete)
        case other(JSON)
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.Reply.ApplyWrites.Results {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("com.atproto.repo.applyWrites#createResult") {
                    return .comAtprotoRepoApplyWritesCreateResult(try Bluesky.ComAtprotoRepoApplyWritesCreateResult.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("com.atproto.repo.applyWrites#updateResult") {
                    return .comAtprotoRepoApplyWritesUpdateResult(try Bluesky.ComAtprotoRepoApplyWritesUpdateResult.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("com.atproto.repo.applyWrites#deleteResult") {
                    return .comAtprotoRepoApplyWritesDeleteResult(try Bluesky.ComAtprotoRepoApplyWritesDeleteResult.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .comAtprotoRepoApplyWritesCreateResult(let value): try Bluesky.ComAtprotoRepoApplyWritesCreateResult.coder.json(value)
                case .comAtprotoRepoApplyWritesUpdateResult(let value): try Bluesky.ComAtprotoRepoApplyWritesUpdateResult.coder.json(value)
                case .comAtprotoRepoApplyWritesDeleteResult(let value): try Bluesky.ComAtprotoRepoApplyWritesDeleteResult.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.Reply.ApplyWrites {
    public enum Results: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoRepoApplyWritesCreateResult(Bluesky.ComAtprotoRepoApplyWritesCreateResult)
        indirect case comAtprotoRepoApplyWritesUpdateResult(Bluesky.ComAtprotoRepoApplyWritesUpdateResult)
        indirect case comAtprotoRepoApplyWritesDeleteResult(Bluesky.ComAtprotoRepoApplyWritesDeleteResult)
        case other(JSON)
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.Reply.CreateRecord.ValidationStatus {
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

extension BlueskyContracts2.Com.Atproto.Repo.Reply.CreateRecord {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case unknown
        case other(String)
    }
}

extension BlueskyContracts2.Com.Atproto.Repo.Reply.PutRecord.ValidationStatus {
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

extension BlueskyContracts2.Com.Atproto.Repo.Reply.PutRecord {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case unknown
        case other(String)
    }
}
