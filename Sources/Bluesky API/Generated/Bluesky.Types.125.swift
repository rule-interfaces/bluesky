import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoRepoApplyWritesDelete: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var collection: String
        public var rkey: String

        public init(type: String, collection: String, rkey: String) {
            self.type = type
            self.collection = collection
            self.rkey = rkey
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoRepoDefsCommitMeta: Hashable, Sendable, JSON.Coded {
        public var cid: String
        public var rev: String

        public init(cid: String, rev: String) {
            self.cid = cid
            self.rev = rev
        }
    }
}
