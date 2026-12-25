import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoLabelDefsLabel: Hashable, Sendable, JSON.Coded {
        public var src: String
        public var uri: String
        public var val: String
        public var cts: String
        public var ver: Int64?
        public var cid: String?
        public var neg: Bool?
        public var exp: String?
        public var sig: Bluesky.ComAtprotoLabelDefsLabel.Sig?

        public init(src: String, uri: String, val: String, cts: String, ver: Int64? = nil, cid: String? = nil, neg: Bool? = nil, exp: String? = nil, sig: Bluesky.ComAtprotoLabelDefsLabel.Sig? = nil) {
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
