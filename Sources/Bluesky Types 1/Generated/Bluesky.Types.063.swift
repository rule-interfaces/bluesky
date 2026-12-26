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
    public struct ComAtprotoAdminDefsRepoBlobRef: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ComAtprotoAdminDefsRepoBlobRef.TypeValue
        public var did: Coder::Coder.Text<W3C.DID>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        @Named("recordUri")
        public var recordUri: Coder::Coder.Text<Bluesky.ATProtocol.URI>?

        public init(did: Coder::Coder.Text<W3C.DID>, cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>, recordUri: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil) {
            self.did = did
            self.cid = cid
            self.recordUri = recordUri
            self.type = .comAtprotoAdminDefsRepoBlobRef
        }

        private init(
            type: Bluesky.ComAtprotoAdminDefsRepoBlobRef.TypeValue,
            did: Coder::Coder.Text<W3C.DID>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            recordUri: Coder::Coder.Text<Bluesky.ATProtocol.URI>?
        ) {
            self.type = type
            self.did = did
            self.cid = cid
            self.recordUri = recordUri
        }
    }
}

extension Bluesky.ComAtprotoAdminDefsRepoBlobRef.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ComAtprotoAdminDefsRepoBlobRef {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comAtprotoAdminDefsRepoBlobRef = "com.atproto.admin.defs#repoBlobRef"
    }
}
