import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSpaceApplyWritesDeleteResult: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSpaceAuthorizeSpaceSyncNotify: Hashable, Sendable, JSON.Coded {
        public var endpoint: String
        public var token: String

        public init(endpoint: String, token: String) {
            self.endpoint = endpoint
            self.token = token
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoPersonalspacePolicy: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}
