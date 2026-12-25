import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoAdminDefsRepoBlobRef: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var did: String
        public var cid: String
        @Named("recordUri")
        public var recordUri: String?

        public init(type: String, did: String, cid: String, recordUri: String? = nil) {
            self.type = type
            self.did = did
            self.cid = cid
            self.recordUri = recordUri
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoAdminDefsStatusAttr: Hashable, Sendable, JSON.Coded {
        public var applied: Bool
        public var ref: String?

        public init(applied: Bool, ref: String? = nil) {
            self.applied = applied
            self.ref = ref
        }
    }
}
