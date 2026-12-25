import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoIdentityDefsIdentityInfo: Hashable, Sendable, JSON.Coded {
        public var did: String
        public var handle: String
        @Named("didDoc")
        public var didDoc: JSON

        public init(did: String, handle: String, didDoc: JSON) {
            self.did = did
            self.handle = handle
            self.didDoc = didDoc
        }
    }
}
