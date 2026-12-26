public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoRepoListRecordsRecord: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        public var value: JSON

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>, value: JSON) {
            self.uri = uri
            self.cid = cid
            self.value = value
        }
    }
}
