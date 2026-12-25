import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoRepoApplyWritesCreate: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var collection: String
        public var value: JSON
        public var rkey: String?

        public init(type: String, collection: String, value: JSON, rkey: String? = nil) {
            self.type = type
            self.collection = collection
            self.value = value
            self.rkey = rkey
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoRepoApplyWritesUpdate: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var collection: String
        public var rkey: String
        public var value: JSON

        public init(type: String, collection: String, rkey: String, value: JSON) {
            self.type = type
            self.collection = collection
            self.rkey = rkey
            self.value = value
        }
    }
}
