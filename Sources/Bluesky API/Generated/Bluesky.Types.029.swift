import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsSkeletonFeedPost: Hashable, Sendable, JSON.Coded {
        public var post: String
        public var reason: Bluesky.AppBskyFeedDefsSkeletonFeedPost.Reason?
        @Named("feedContext")
        public var feedContext: String?

        public init(post: String, reason: Bluesky.AppBskyFeedDefsSkeletonFeedPost.Reason? = nil, feedContext: String? = nil) {
            self.post = post
            self.reason = reason
            self.feedContext = feedContext
        }
    }
}

extension Bluesky.AppBskyFeedDefsSkeletonFeedPost {
    public enum Reason: Hashable, Sendable, JSON.Coded {
        indirect case appBskyFeedDefsSkeletonReasonRepost(Bluesky.AppBskyFeedDefsSkeletonReasonRepost)
        indirect case appBskyFeedDefsSkeletonReasonPin(Bluesky.AppBskyFeedDefsSkeletonReasonPin)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("app.bsky.feed.defs#skeletonReasonRepost") {
                        return .appBskyFeedDefsSkeletonReasonRepost(try Bluesky.AppBskyFeedDefsSkeletonReasonRepost.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.feed.defs#skeletonReasonPin") {
                        return .appBskyFeedDefsSkeletonReasonPin(try Bluesky.AppBskyFeedDefsSkeletonReasonPin.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .appBskyFeedDefsSkeletonReasonRepost(let value): try Bluesky.AppBskyFeedDefsSkeletonReasonRepost.coder.json(value)
                    case .appBskyFeedDefsSkeletonReasonPin(let value): try Bluesky.AppBskyFeedDefsSkeletonReasonPin.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
