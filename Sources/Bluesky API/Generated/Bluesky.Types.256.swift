import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsReasonPin: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsSkeletonReasonRepost: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var repost: String

        public init(type: String, repost: String) {
            self.type = type
            self.repost = repost
        }
    }
}
