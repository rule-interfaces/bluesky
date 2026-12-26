public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereTimelineV2ActivityItemRelatedActivity: Hashable, Sendable, JSON.Coded {
        public var ref: Bluesky.ComAtprotoRepoStrongRef
        public var collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>
        @Named("indexedAt")
        public var indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var actor: Coder::Coder.Text<W3C.DID>

        public init(
            ref: Bluesky.ComAtprotoRepoStrongRef,
            collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            actor: Coder::Coder.Text<W3C.DID>
        ) {
            self.ref = ref
            self.collection = collection
            self.indexedAt = indexedAt
            self.actor = actor
        }
    }
}
