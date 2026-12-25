import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereTimelineV2ActivityActorGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var collection: String
        @Named("indexedAt")
        public var indexedAt: String
        public var actor: String
        public var subjects: [Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubject]
        public var activities: [Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityActorGroupItem]

        public init(
            type: String,
            collection: String,
            indexedAt: String,
            actor: String,
            subjects: [Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubject],
            activities: [Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityActorGroupItem]
        ) {
            self.type = type
            self.collection = collection
            self.indexedAt = indexedAt
            self.actor = actor
            self.subjects = subjects
            self.activities = activities
        }
    }
}
