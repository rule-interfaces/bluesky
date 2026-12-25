import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsThreadViewPost: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var post: Bluesky.AppBskyFeedDefsPostView
        public var parent: Bluesky.AppBskyFeedDefsThreadViewPost.Parent?
        public var replies: [Bluesky.AppBskyFeedDefsThreadViewPost.Replies]?
        @Named("threadContext")
        public var threadContext: Bluesky.AppBskyFeedDefsThreadContext?

        public init(
            type: String,
            post: Bluesky.AppBskyFeedDefsPostView,
            parent: Bluesky.AppBskyFeedDefsThreadViewPost.Parent? = nil,
            replies: [Bluesky.AppBskyFeedDefsThreadViewPost.Replies]? = nil,
            threadContext: Bluesky.AppBskyFeedDefsThreadContext? = nil
        ) {
            self.type = type
            self.post = post
            self.parent = parent
            self.replies = replies
            self.threadContext = threadContext
        }
    }
}

extension Bluesky.AppBskyFeedDefsThreadViewPost {
    public enum Parent: Hashable, Sendable, JSON.Coded {
        indirect case appBskyFeedDefsThreadViewPost(Bluesky.AppBskyFeedDefsThreadViewPost)
        indirect case appBskyFeedDefsNotFoundPost(Bluesky.AppBskyFeedDefsNotFoundPost)
        indirect case appBskyFeedDefsBlockedPost(Bluesky.AppBskyFeedDefsBlockedPost)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("app.bsky.feed.defs#blockedPost") && json["blocked"] == .bool(true) {
                        return .appBskyFeedDefsBlockedPost(try Bluesky.AppBskyFeedDefsBlockedPost.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.feed.defs#notFoundPost") && json["notFound"] == .bool(true) {
                        return .appBskyFeedDefsNotFoundPost(try Bluesky.AppBskyFeedDefsNotFoundPost.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.feed.defs#threadViewPost") {
                        return .appBskyFeedDefsThreadViewPost(try Bluesky.AppBskyFeedDefsThreadViewPost.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .appBskyFeedDefsThreadViewPost(let value): try Bluesky.AppBskyFeedDefsThreadViewPost.coder.json(value)
                    case .appBskyFeedDefsNotFoundPost(let value): try Bluesky.AppBskyFeedDefsNotFoundPost.coder.json(value)
                    case .appBskyFeedDefsBlockedPost(let value): try Bluesky.AppBskyFeedDefsBlockedPost.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Bluesky.AppBskyFeedDefsThreadViewPost {
    public enum Replies: Hashable, Sendable, JSON.Coded {
        indirect case appBskyFeedDefsThreadViewPost(Bluesky.AppBskyFeedDefsThreadViewPost)
        indirect case appBskyFeedDefsNotFoundPost(Bluesky.AppBskyFeedDefsNotFoundPost)
        indirect case appBskyFeedDefsBlockedPost(Bluesky.AppBskyFeedDefsBlockedPost)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("app.bsky.feed.defs#blockedPost") && json["blocked"] == .bool(true) {
                        return .appBskyFeedDefsBlockedPost(try Bluesky.AppBskyFeedDefsBlockedPost.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.feed.defs#notFoundPost") && json["notFound"] == .bool(true) {
                        return .appBskyFeedDefsNotFoundPost(try Bluesky.AppBskyFeedDefsNotFoundPost.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.feed.defs#threadViewPost") {
                        return .appBskyFeedDefsThreadViewPost(try Bluesky.AppBskyFeedDefsThreadViewPost.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .appBskyFeedDefsThreadViewPost(let value): try Bluesky.AppBskyFeedDefsThreadViewPost.coder.json(value)
                    case .appBskyFeedDefsNotFoundPost(let value): try Bluesky.AppBskyFeedDefsNotFoundPost.coder.json(value)
                    case .appBskyFeedDefsBlockedPost(let value): try Bluesky.AppBskyFeedDefsBlockedPost.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
