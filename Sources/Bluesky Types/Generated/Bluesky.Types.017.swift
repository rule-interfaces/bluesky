public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedGetLikesLike: Hashable, Sendable, JSON.Coded {
        @Named("indexedAt")
        public var indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var actor: Bluesky.AppBskyActorDefsProfileView

        public init(indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, actor: Bluesky.AppBskyActorDefsProfileView) {
            self.indexedAt = indexedAt
            self.createdAt = createdAt
            self.actor = actor
        }
    }
}
