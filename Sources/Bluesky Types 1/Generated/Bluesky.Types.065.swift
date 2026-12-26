public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_4648
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoLabelDefsLabel: Hashable, Sendable, JSON.Coded {
        public var src: Coder::Coder.Text<W3C.DID>
        public var uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var val: String
        public var cts: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var ver: Int64?
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>?
        public var neg: Bool?
        public var exp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sig: Bluesky.ComAtprotoLabelDefsLabel.Sig?

        public init(
            src: Coder::Coder.Text<W3C.DID>,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            val: String,
            cts: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            ver: Int64? = nil,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil,
            neg: Bool? = nil,
            exp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sig: Bluesky.ComAtprotoLabelDefsLabel.Sig? = nil
        ) {
            self.src = src
            self.uri = uri
            self.val = val
            self.cts = cts
            self.ver = ver
            self.cid = cid
            self.neg = neg
            self.exp = exp
            self.sig = sig
        }
    }
}

extension Bluesky.ComAtprotoLabelDefsLabel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sig: Hashable, Sendable, JSON.Coded {
        @Named("$bytes")
        public var bytes: IETF.RFC.`4648`.Base64.Bytes

        public init(bytes: IETF.RFC.`4648`.Base64.Bytes) {
            self.bytes = bytes
        }
    }
}
