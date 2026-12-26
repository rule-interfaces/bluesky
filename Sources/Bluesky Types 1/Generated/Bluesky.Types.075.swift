public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoRepoListMissingBlobsRecordBlob: Hashable, Sendable, JSON.Coded {
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        @Named("recordUri")
        public var recordUri: Coder::Coder.Text<Bluesky.ATProtocol.URI>

        public init(cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>, recordUri: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.cid = cid
            self.recordUri = recordUri
        }
    }
}
