public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSpaceDefsCommit: Hashable, Sendable, JSON.Coded {
        public var ver: Int64
        public var repo: Coder::Coder.Text<W3C.DID>
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var rev: Coder::Coder.Text<Bluesky.ATProtocol.TID>
        public var data: Bluesky.ComAtprotoSpaceDefsCommit.Data

        public init(
            ver: Int64,
            repo: Coder::Coder.Text<W3C.DID>,
            space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
            rev: Coder::Coder.Text<Bluesky.ATProtocol.TID>,
            data: Bluesky.ComAtprotoSpaceDefsCommit.Data
        ) {
            self.ver = ver
            self.repo = repo
            self.space = space
            self.rev = rev
            self.data = data
        }
    }
}

extension Bluesky.ComAtprotoSpaceDefsCommit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("$bytes")
        public var bytes: IETF.RFC.`4648`.Base64.Bytes

        public init(bytes: IETF.RFC.`4648`.Base64.Bytes) {
            self.bytes = bytes
        }
    }
}
