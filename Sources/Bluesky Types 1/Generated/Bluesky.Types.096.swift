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
    public struct ComAtprotoSpaceDefsRepoRemoved: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ComAtprotoSpaceDefsRepoRemoved.TypeValue
        public var repo: Coder::Coder.Text<W3C.DID>
        @Named("spaceRev")
        public var spaceRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>
        @Named("prevSpaceRev")
        public var prevSpaceRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>?

        public init(repo: Coder::Coder.Text<W3C.DID>, spaceRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>, prevSpaceRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>? = nil) {
            self.repo = repo
            self.spaceRev = spaceRev
            self.prevSpaceRev = prevSpaceRev
            self.type = .comAtprotoSpaceDefsRepoRemoved
        }

        private init(
            type: Bluesky.ComAtprotoSpaceDefsRepoRemoved.TypeValue,
            repo: Coder::Coder.Text<W3C.DID>,
            spaceRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>,
            prevSpaceRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>?
        ) {
            self.type = type
            self.repo = repo
            self.spaceRev = spaceRev
            self.prevSpaceRev = prevSpaceRev
        }
    }
}

extension Bluesky.ComAtprotoSpaceDefsRepoRemoved.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ComAtprotoSpaceDefsRepoRemoved {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comAtprotoSpaceDefsRepoRemoved = "com.atproto.space.defs#repoRemoved"
    }
}
