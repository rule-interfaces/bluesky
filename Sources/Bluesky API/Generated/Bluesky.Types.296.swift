import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubjectGroupItem: Hashable, Sendable, JSON.Coded {
        public var ref: Bluesky.ComAtprotoRepoStrongRef
        @Named("indexedAt")
        public var indexedAt: String
        public var actor: String

        public init(ref: Bluesky.ComAtprotoRepoStrongRef, indexedAt: String, actor: String) {
            self.ref = ref
            self.indexedAt = indexedAt
            self.actor = actor
        }
    }
}
