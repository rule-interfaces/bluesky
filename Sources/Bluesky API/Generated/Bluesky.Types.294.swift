import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereTimelineV2ActivityItemRelatedActivity: Hashable, Sendable, JSON.Coded {
        public var ref: Bluesky.ComAtprotoRepoStrongRef
        public var collection: String
        @Named("indexedAt")
        public var indexedAt: String
        public var actor: String

        public init(ref: Bluesky.ComAtprotoRepoStrongRef, collection: String, indexedAt: String, actor: String) {
            self.ref = ref
            self.collection = collection
            self.indexedAt = indexedAt
            self.actor = actor
        }
    }
}
