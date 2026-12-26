public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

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

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoIdentityDefsIdentityInfo: Hashable, Sendable, JSON.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        public var handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>
        @Named("didDoc")
        public var didDoc: JSON

        public init(did: Coder::Coder.Text<W3C.DID>, handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>, didDoc: JSON) {
            self.did = did
            self.handle = handle
            self.didDoc = didDoc
        }
    }
}
