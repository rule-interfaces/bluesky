import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoAdminDefsRepoRef: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var did: String

        public init(type: String, did: String) {
            self.type = type
            self.did = did
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoRepoStrongRefMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var uri: String
        public var cid: String

        public init(type: String, uri: String, cid: String) {
            self.type = type
            self.uri = uri
            self.cid = cid
        }
    }
}
