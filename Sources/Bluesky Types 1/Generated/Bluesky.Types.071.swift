public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoRepoDefsCommitMeta: Hashable, Sendable, JSON.Coded {
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        public var rev: Coder::Coder.Text<Bluesky.ATProtocol.TID>

        public init(cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>, rev: Coder::Coder.Text<Bluesky.ATProtocol.TID>) {
            self.cid = cid
            self.rev = rev
        }
    }
}
