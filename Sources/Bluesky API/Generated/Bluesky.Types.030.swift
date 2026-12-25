import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedGetLikesLike: Hashable, Sendable, JSON.Coded {
        @Named("indexedAt")
        public var indexedAt: String
        @Named("createdAt")
        public var createdAt: String
        public var actor: Bluesky.AppBskyActorDefsProfileView

        public init(indexedAt: String, createdAt: String, actor: Bluesky.AppBskyActorDefsProfileView) {
            self.indexedAt = indexedAt
            self.createdAt = createdAt
            self.actor = actor
        }
    }
}
