import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoRepoApplyWritesDeleteResult: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoRepoListMissingBlobsRecordBlob: Hashable, Sendable, JSON.Coded {
        public var cid: String
        @Named("recordUri")
        public var recordUri: String

        public init(cid: String, recordUri: String) {
            self.cid = cid
            self.recordUri = recordUri
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoRepoListRecordsRecord: Hashable, Sendable, JSON.Coded {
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
