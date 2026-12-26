public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSpaceListRepoOpsOpEntry: Hashable, Sendable, JSON.Coded {
        public var rev: Coder::Coder.Text<Bluesky.ATProtocol.TID>
        public var collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>
        public var rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>?
        public var prev: Coder::Coder.Text<Bluesky.ATProtocol.CID>?
        public var value: JSON?

        public init(
            rev: Coder::Coder.Text<Bluesky.ATProtocol.TID>,
            collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
            rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil,
            prev: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil,
            value: JSON? = nil
        ) {
            self.rev = rev
            self.collection = collection
            self.rkey = rkey
            self.cid = cid
            self.prev = prev
            self.value = value
        }
    }
}
