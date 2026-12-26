public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedSearchTopicsTopicView: Hashable, Sendable, JSON.Coded {
        public var value: String
        @Named("postCount")
        public var postCount: Int64
        @Named("postCountWindow")
        public var postCountWindow: Int64

        public init(value: String, postCount: Int64, postCountWindow: Int64) {
            self.value = value
            self.postCount = postCount
            self.postCountWindow = postCountWindow
        }
    }
}
