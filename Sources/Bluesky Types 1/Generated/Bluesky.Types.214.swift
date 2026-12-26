public import Bluesky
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
    public struct AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubjectGroupItem: Hashable, Sendable, JSON.Coded {
        public var ref: Bluesky.ComAtprotoRepoStrongRef
        @Named("indexedAt")
        public var indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var actor: Coder::Coder.Text<W3C.DID>

        public init(ref: Bluesky.ComAtprotoRepoStrongRef, indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, actor: Coder::Coder.Text<W3C.DID>) {
            self.ref = ref
            self.indexedAt = indexedAt
            self.actor = actor
        }
    }
}
