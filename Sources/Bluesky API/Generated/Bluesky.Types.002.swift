import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsSavedFeedsPref: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var pinned: [String]
        public var saved: [String]
        @Named("timelineIndex")
        public var timelineIndex: Int64?

        public init(type: String, pinned: [String], saved: [String], timelineIndex: Int64? = nil) {
            self.type = type
            self.pinned = pinned
            self.saved = saved
            self.timelineIndex = timelineIndex
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsSavedFeedsPrefV2: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var items: [Bluesky.AppBskyActorDefsSavedFeed]

        public init(type: String, items: [Bluesky.AppBskyActorDefsSavedFeed]) {
            self.type = type
            self.items = items
        }
    }
}
