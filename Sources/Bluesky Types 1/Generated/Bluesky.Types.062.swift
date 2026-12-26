public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoRepoStrongRefMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ComAtprotoRepoStrongRefMember.TypeValue
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>) {
            self.uri = uri
            self.cid = cid
            self.type = .comAtprotoRepoStrongRef
        }

        private init(type: Bluesky.ComAtprotoRepoStrongRefMember.TypeValue, uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>) {
            self.type = type
            self.uri = uri
            self.cid = cid
        }
    }
}

extension Bluesky.ComAtprotoRepoStrongRefMember.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ComAtprotoRepoStrongRefMember {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comAtprotoRepoStrongRef = "com.atproto.repo.strongRef"
    }
}
