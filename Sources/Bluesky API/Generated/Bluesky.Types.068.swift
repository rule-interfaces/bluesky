import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubjectGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var collection: String
        @Named("indexedAt")
        public var indexedAt: String
        public var subject: Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubject
        public var activities: [Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubjectGroupItem]

        public init(
            type: String,
            collection: String,
            indexedAt: String,
            subject: Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubject,
            activities: [Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubjectGroupItem]
        ) {
            self.type = type
            self.collection = collection
            self.indexedAt = indexedAt
            self.subject = subject
            self.activities = activities
        }
    }
}
