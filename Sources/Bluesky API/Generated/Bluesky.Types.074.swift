import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedDefsSkeletonTrend: Hashable, Sendable, JSON.Coded {
        public var topic: String
        @Named("displayName")
        public var displayName: String
        public var link: String
        @Named("startedAt")
        public var startedAt: String
        @Named("postCount")
        public var postCount: Int64
        public var dids: [String]
        public var description: String?
        public var status: String?
        public var category: String?

        public init(topic: String, displayName: String, link: String, startedAt: String, postCount: Int64, dids: [String], description: String? = nil, status: String? = nil, category: String? = nil) {
            self.topic = topic
            self.displayName = displayName
            self.link = link
            self.startedAt = startedAt
            self.postCount = postCount
            self.dids = dids
            self.description = description
            self.status = status
            self.category = category
        }
    }
}
