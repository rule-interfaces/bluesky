public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types_1
public import Coder
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsThreadgateView: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>?
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>?
        public var record: JSON?
        public var lists: [Bluesky.AppBskyGraphDefsListViewBasic]?

        public init(
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil,
            record: JSON? = nil,
            lists: [Bluesky.AppBskyGraphDefsListViewBasic]? = nil
        ) {
            self.uri = uri
            self.cid = cid
            self.record = record
            self.lists = lists
        }
    }
}
