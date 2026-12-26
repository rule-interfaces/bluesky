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
    public struct ComAtprotoSpaceDefsRepoWrite: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ComAtprotoSpaceDefsRepoWrite.TypeValue
        public var repo: Coder::Coder.Text<W3C.DID>
        @Named("repoRev")
        public var repoRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>
        public var data: Bluesky.ComAtprotoSpaceDefsRepoWrite.Data
        @Named("spaceRev")
        public var spaceRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>
        @Named("prevSpaceRev")
        public var prevSpaceRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>?

        public init(
            repo: Coder::Coder.Text<W3C.DID>,
            repoRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>,
            data: Bluesky.ComAtprotoSpaceDefsRepoWrite.Data,
            spaceRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>,
            prevSpaceRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>? = nil
        ) {
            self.repo = repo
            self.repoRev = repoRev
            self.data = data
            self.spaceRev = spaceRev
            self.prevSpaceRev = prevSpaceRev
            self.type = .comAtprotoSpaceDefsRepoWrite
        }

        private init(
            type: Bluesky.ComAtprotoSpaceDefsRepoWrite.TypeValue,
            repo: Coder::Coder.Text<W3C.DID>,
            repoRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>,
            data: Bluesky.ComAtprotoSpaceDefsRepoWrite.Data,
            spaceRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>,
            prevSpaceRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>?
        ) {
            self.type = type
            self.repo = repo
            self.repoRev = repoRev
            self.data = data
            self.spaceRev = spaceRev
            self.prevSpaceRev = prevSpaceRev
        }
    }
}

extension Bluesky.ComAtprotoSpaceDefsRepoWrite.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ComAtprotoSpaceDefsRepoWrite {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comAtprotoSpaceDefsRepoWrite = "com.atproto.space.defs#repoWrite"
    }
}

extension Bluesky.ComAtprotoSpaceDefsRepoWrite {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("$bytes")
        public var bytes: IETF.RFC.`4648`.Base64.Bytes

        public init(bytes: IETF.RFC.`4648`.Base64.Bytes) {
            self.bytes = bytes
        }
    }
}
