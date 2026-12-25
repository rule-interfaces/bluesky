import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsSkeletonReasonPin: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsThreadContext: Hashable, Sendable, JSON.Coded {
        @Named("rootAuthorLike")
        public var rootAuthorLike: String?

        public init(rootAuthorLike: String? = nil) {
            self.rootAuthorLike = rootAuthorLike
        }
    }
}
