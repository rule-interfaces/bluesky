import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereTimelineV2ActivityActorGroupItem: Hashable, Sendable, JSON.Coded {
        public var ref: Bluesky.ComAtprotoRepoStrongRef
        @Named("indexedAt")
        public var indexedAt: String
        public var subject: String

        public init(ref: Bluesky.ComAtprotoRepoStrongRef, indexedAt: String, subject: String) {
            self.ref = ref
            self.indexedAt = indexedAt
            self.subject = subject
        }
    }
}
