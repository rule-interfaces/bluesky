import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereTimelineV2ActivityItem: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var ref: Bluesky.ComAtprotoRepoStrongRef
        public var collection: String
        @Named("indexedAt")
        public var indexedAt: String
        public var actor: String
        public var subject: Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubject
        @Named("relatedActivity")
        public var relatedActivity: [Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityItemRelatedActivity]?

        public init(
            type: String,
            ref: Bluesky.ComAtprotoRepoStrongRef,
            collection: String,
            indexedAt: String,
            actor: String,
            subject: Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubject,
            relatedActivity: [Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityItemRelatedActivity]? = nil
        ) {
            self.type = type
            self.ref = ref
            self.collection = collection
            self.indexedAt = indexedAt
            self.actor = actor
            self.subject = subject
            self.relatedActivity = relatedActivity
        }
    }
}
