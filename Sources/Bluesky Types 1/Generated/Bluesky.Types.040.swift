public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedDefsTrendingTopic: Hashable, Sendable, JSON.Coded {
        public var topic: String
        public var link: String
        @Named("displayName")
        public var displayName: String?
        public var description: String?

        public init(topic: String, link: String, displayName: String? = nil, description: String? = nil) {
            self.topic = topic
            self.link = link
            self.displayName = displayName
            self.description = description
        }
    }
}
