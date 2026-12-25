import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoServerListAppPasswordsAppPassword: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("createdAt")
        public var createdAt: String
        public var privileged: Bool?

        public init(name: String, createdAt: String, privileged: Bool? = nil) {
            self.name = name
            self.createdAt = createdAt
            self.privileged = privileged
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSpaceApplyWritesCreate: Hashable, Sendable, JSON.Coded {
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
