public import Byte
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

extension Bluesky.API.Com.Atproto {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repo: Repo.Interface, Sendable {
        public protocol Interface {
            func applyWrites(_ request: Bluesky.API.Com.Atproto.Repo.Request.ApplyWrites) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Repo.Reply.ApplyWrites
            func createRecord(_ request: Bluesky.API.Com.Atproto.Repo.Request.CreateRecord) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Repo.Reply.CreateRecord
            func deleteRecord(_ request: Bluesky.API.Com.Atproto.Repo.Request.DeleteRecord) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Repo.Reply.DeleteRecord
            func describeRepo(_ query: Bluesky.API.Com.Atproto.Repo.Request.DescribeRepoQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Repo.Reply.DescribeRepo
            func getRecord(_ query: Bluesky.API.Com.Atproto.Repo.Request.GetRecordQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Repo.Reply.GetRecord
            func importRepo(_ request: [Byte]) async throws(Bluesky.Failure)
            func listMissingBlobs(_ query: Bluesky.API.Com.Atproto.Repo.Request.ListMissingBlobsQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Repo.Reply.ListMissingBlobs
            func listRecords(_ query: Bluesky.API.Com.Atproto.Repo.Request.ListRecordsQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Repo.Reply.ListRecords
            func putRecord(_ request: Bluesky.API.Com.Atproto.Repo.Request.PutRecord) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Repo.Reply.PutRecord
            func uploadBlob(_ request: [Byte]) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Repo.Reply.UploadBlob
        }
    }
}

extension Bluesky.API.Com.Atproto.Repo: HTTP.Interface {}

extension Bluesky.API.Com.Atproto.Repo.ApplyWrites: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.repo.applyWrites"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Repo.Request.ApplyWrites.self)
    }
}

extension Bluesky.API.Com.Atproto.Repo.CreateRecord: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.repo.createRecord"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Repo.Request.CreateRecord.self)
    }
}

extension Bluesky.API.Com.Atproto.Repo.DeleteRecord: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.repo.deleteRecord"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Repo.Request.DeleteRecord.self)
    }
}

extension Bluesky.API.Com.Atproto.Repo.DescribeRepo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.repo.describeRepo"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Repo.Request.DescribeRepoQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Repo.GetRecord: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.repo.getRecord"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Repo.Request.GetRecordQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Repo.ImportRepo: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.repo.importRepo"
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "vnd.ipld.car"))
    }
}

extension Bluesky.API.Com.Atproto.Repo.ListMissingBlobs: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.repo.listMissingBlobs"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Repo.Request.ListMissingBlobsQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Repo.ListRecords: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.repo.listRecords"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Repo.Request.ListRecordsQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Repo.PutRecord: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.repo.putRecord"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Repo.Request.PutRecord.self)
    }
}

extension Bluesky.API.Com.Atproto.Repo.UploadBlob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.repo.uploadBlob"
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension Bluesky.API.Com.Atproto.Repo {
    public enum Request {}
}

extension Bluesky.API.Com.Atproto.Repo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyWrites: Hashable, Sendable, JSON.Coded {
        public var repo: String
        public var writes: [Bluesky.API.Com.Atproto.Repo.Request.ApplyWrites.Writes]
        public var validate: Bool?
        @Named("swapCommit")
        public var swapCommit: String?

        public init(repo: String, writes: [Bluesky.API.Com.Atproto.Repo.Request.ApplyWrites.Writes], validate: Bool? = nil, swapCommit: String? = nil) {
            self.repo = repo
            self.writes = writes
            self.validate = validate
            self.swapCommit = swapCommit
        }
    }
}

extension Bluesky.API.Com.Atproto.Repo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRecord: Hashable, Sendable, JSON.Coded {
        public var repo: String
        public var collection: String
        public var record: JSON
        public var rkey: String?
        public var validate: Bool?
        @Named("swapCommit")
        public var swapCommit: String?

        public init(repo: String, collection: String, record: JSON, rkey: String? = nil, validate: Bool? = nil, swapCommit: String? = nil) {
            self.repo = repo
            self.collection = collection
            self.record = record
            self.rkey = rkey
            self.validate = validate
            self.swapCommit = swapCommit
        }
    }
}

extension Bluesky.API.Com.Atproto.Repo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteRecord: Hashable, Sendable, JSON.Coded {
        public var repo: String
        public var collection: String
        public var rkey: String
        @Named("swapRecord")
        public var swapRecord: String?
        @Named("swapCommit")
        public var swapCommit: String?

        public init(repo: String, collection: String, rkey: String, swapRecord: String? = nil, swapCommit: String? = nil) {
            self.repo = repo
            self.collection = collection
            self.rkey = rkey
            self.swapRecord = swapRecord
            self.swapCommit = swapCommit
        }
    }
}

extension Bluesky.API.Com.Atproto.Repo.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DescribeRepoQuery: Hashable, Sendable, Form.Coded {
        public var repo: String

        public init(repo: String) {
            self.repo = repo
        }
    }
}

extension Bluesky.API.Com.Atproto.Repo.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRecordQuery: Hashable, Sendable, Form.Coded {
        public var repo: String
        public var collection: String
        public var rkey: String
        public var cid: String?

        public init(repo: String, collection: String, rkey: String, cid: String? = nil) {
            self.repo = repo
            self.collection = collection
            self.rkey = rkey
            self.cid = cid
        }
    }
}

extension Bluesky.API.Com.Atproto.Repo.Request {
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

extension Bluesky.API.Com.Atproto.Repo.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListRecordsQuery: Hashable, Sendable, Form.Coded {
        public var repo: String
        public var collection: String
        public var limit: Int64?
        public var cursor: String?
        public var reverse: Bool?

        public init(repo: String, collection: String, limit: Int64? = nil, cursor: String? = nil, reverse: Bool? = nil) {
            self.repo = repo
            self.collection = collection
            self.limit = limit
            self.cursor = cursor
            self.reverse = reverse
        }
    }
}

extension Bluesky.API.Com.Atproto.Repo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutRecord: Hashable, Sendable, JSON.Coded {
        public var repo: String
        public var collection: String
        public var rkey: String
        public var record: JSON
        public var validate: Bool?
        @Named("swapRecord")
        public var swapRecord: String?
        @Named("swapCommit")
        public var swapCommit: String?

        public init(repo: String, collection: String, rkey: String, record: JSON, validate: Bool? = nil, swapRecord: String? = nil, swapCommit: String? = nil) {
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

extension Bluesky.API.Com.Atproto.Repo {
    public enum Reply {}
}

extension Bluesky.API.Com.Atproto.Repo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyWrites: Hashable, Sendable, JSON.Coded {
        public var commit: Bluesky.ComAtprotoRepoDefsCommitMeta?
        public var results: [Bluesky.API.Com.Atproto.Repo.Reply.ApplyWrites.Results]?

        public init(commit: Bluesky.ComAtprotoRepoDefsCommitMeta? = nil, results: [Bluesky.API.Com.Atproto.Repo.Reply.ApplyWrites.Results]? = nil) {
            self.commit = commit
            self.results = results
        }
    }
}

extension Bluesky.API.Com.Atproto.Repo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRecord: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var cid: String
        public var commit: Bluesky.ComAtprotoRepoDefsCommitMeta?
        @Named("validationStatus")
        public var validationStatus: Bluesky.API.Com.Atproto.Repo.Reply.CreateRecord.ValidationStatus?

        public init(uri: String, cid: String, commit: Bluesky.ComAtprotoRepoDefsCommitMeta? = nil, validationStatus: Bluesky.API.Com.Atproto.Repo.Reply.CreateRecord.ValidationStatus? = nil) {
            self.uri = uri
            self.cid = cid
            self.commit = commit
            self.validationStatus = validationStatus
        }
    }
}

extension Bluesky.API.Com.Atproto.Repo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteRecord: Hashable, Sendable, JSON.Coded {
        public var commit: Bluesky.ComAtprotoRepoDefsCommitMeta?

        public init(commit: Bluesky.ComAtprotoRepoDefsCommitMeta? = nil) {
            self.commit = commit
        }
    }
}

extension Bluesky.API.Com.Atproto.Repo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeRepo: Hashable, Sendable, JSON.Coded {
        public var handle: String
        public var did: String
        @Named("didDoc")
        public var didDoc: JSON
        public var collections: [String]
        @Named("handleIsCorrect")
        public var handleIsCorrect: Bool

        public init(handle: String, did: String, didDoc: JSON, collections: [String], handleIsCorrect: Bool) {
            self.handle = handle
            self.did = did
            self.didDoc = didDoc
            self.collections = collections
            self.handleIsCorrect = handleIsCorrect
        }
    }
}

extension Bluesky.API.Com.Atproto.Repo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRecord: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var value: JSON
        public var cid: String?

        public init(uri: String, value: JSON, cid: String? = nil) {
            self.uri = uri
            self.value = value
            self.cid = cid
        }
    }
}

extension Bluesky.API.Com.Atproto.Repo.Reply {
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

extension Bluesky.API.Com.Atproto.Repo.Reply {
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

extension Bluesky.API.Com.Atproto.Repo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutRecord: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var cid: String
        public var commit: Bluesky.ComAtprotoRepoDefsCommitMeta?
        @Named("validationStatus")
        public var validationStatus: Bluesky.API.Com.Atproto.Repo.Reply.PutRecord.ValidationStatus?

        public init(uri: String, cid: String, commit: Bluesky.ComAtprotoRepoDefsCommitMeta? = nil, validationStatus: Bluesky.API.Com.Atproto.Repo.Reply.PutRecord.ValidationStatus? = nil) {
            self.uri = uri
            self.cid = cid
            self.commit = commit
            self.validationStatus = validationStatus
        }
    }
}

extension Bluesky.API.Com.Atproto.Repo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadBlob: Hashable, Sendable, JSON.Coded {
        public var blob: Bluesky.Blob

        public init(blob: Bluesky.Blob) {
            self.blob = blob
        }
    }
}

extension Bluesky.API.Com.Atproto.Repo.Request.ApplyWrites {
    public enum Writes: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoRepoApplyWritesCreate(Bluesky.ComAtprotoRepoApplyWritesCreate)
        indirect case comAtprotoRepoApplyWritesUpdate(Bluesky.ComAtprotoRepoApplyWritesUpdate)
        indirect case comAtprotoRepoApplyWritesDelete(Bluesky.ComAtprotoRepoApplyWritesDelete)
        case other(JSON)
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
}

extension Bluesky.API.Com.Atproto.Repo.Reply.ApplyWrites {
    public enum Results: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoRepoApplyWritesCreateResult(Bluesky.ComAtprotoRepoApplyWritesCreateResult)
        indirect case comAtprotoRepoApplyWritesUpdateResult(Bluesky.ComAtprotoRepoApplyWritesUpdateResult)
        indirect case comAtprotoRepoApplyWritesDeleteResult(Bluesky.ComAtprotoRepoApplyWritesDeleteResult)
        case other(JSON)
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
}

extension Bluesky.API.Com.Atproto.Repo.Reply.CreateRecord {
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

extension Bluesky.API.Com.Atproto.Repo.Reply.PutRecord {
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
