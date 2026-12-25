public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSpaceListRecordsRecord: Hashable, Sendable, JSON.Coded {
        public var collection: String
        public var rkey: String
        public var cid: String
        public var value: JSON?

        public init(collection: String, rkey: String, cid: String, value: JSON? = nil) {
            self.collection = collection
            self.rkey = rkey
            self.cid = cid
            self.value = value
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSpaceListRepoOpsOpEntry: Hashable, Sendable, JSON.Coded {
        public var rev: String
        public var collection: String
        public var rkey: String
        public var cid: String?
        public var prev: String?
        public var value: JSON?

        public init(rev: String, collection: String, rkey: String, cid: String? = nil, prev: String? = nil, value: JSON? = nil) {
            self.rev = rev
            self.collection = collection
            self.rkey = rkey
            self.cid = cid
            self.prev = prev
            self.value = value
        }
    }
}
