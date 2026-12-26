public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereTimelineV2ActivityActorGroupItem: Hashable, Sendable, JSON.Coded {
        public var ref: Bluesky.ComAtprotoRepoStrongRef
        @Named("indexedAt")
        public var indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var subject: Coder::Coder.Text<Bluesky.ATProtocol.URI>

        public init(ref: Bluesky.ComAtprotoRepoStrongRef, indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, subject: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.ref = ref
            self.indexedAt = indexedAt
            self.subject = subject
        }
    }
}
