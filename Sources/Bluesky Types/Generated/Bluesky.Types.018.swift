public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsThreadViewPost: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyFeedDefsThreadViewPost.TypeValue
        public var post: Bluesky.AppBskyFeedDefsPostView
        public var parent: Bluesky.AppBskyFeedDefsThreadViewPost.Parent?
        public var replies: [Bluesky.AppBskyFeedDefsThreadViewPost.Replies]?
        @Named("threadContext")
        public var threadContext: Bluesky.AppBskyFeedDefsThreadContext?

        public init(
            post: Bluesky.AppBskyFeedDefsPostView,
            parent: Bluesky.AppBskyFeedDefsThreadViewPost.Parent? = nil,
            replies: [Bluesky.AppBskyFeedDefsThreadViewPost.Replies]? = nil,
            threadContext: Bluesky.AppBskyFeedDefsThreadContext? = nil
        ) {
            self.post = post
            self.parent = parent
            self.replies = replies
            self.threadContext = threadContext
            self.type = .appBskyFeedDefsThreadViewPost
        }

        private init(
            type: Bluesky.AppBskyFeedDefsThreadViewPost.TypeValue,
            post: Bluesky.AppBskyFeedDefsPostView,
            parent: Bluesky.AppBskyFeedDefsThreadViewPost.Parent?,
            replies: [Bluesky.AppBskyFeedDefsThreadViewPost.Replies]?,
            threadContext: Bluesky.AppBskyFeedDefsThreadContext?
        ) {
            self.type = type
            self.post = post
            self.parent = parent
            self.replies = replies
            self.threadContext = threadContext
        }
    }
}

extension Bluesky.AppBskyFeedDefsThreadViewPost.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyFeedDefsThreadViewPost.Parent {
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

extension Bluesky.AppBskyFeedDefsThreadViewPost.Replies {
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

extension Bluesky.AppBskyFeedDefsThreadViewPost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyFeedDefsThreadViewPost = "app.bsky.feed.defs#threadViewPost"
    }
}

extension Bluesky.AppBskyFeedDefsThreadViewPost {
    public enum Parent: Hashable, Sendable, JSON.Coded {
        indirect case appBskyFeedDefsThreadViewPost(Bluesky.AppBskyFeedDefsThreadViewPost)
        indirect case appBskyFeedDefsNotFoundPost(Bluesky.AppBskyFeedDefsNotFoundPost)
        indirect case appBskyFeedDefsBlockedPost(Bluesky.AppBskyFeedDefsBlockedPost)
        case other(JSON)
    }
}

extension Bluesky.AppBskyFeedDefsThreadViewPost {
    public enum Replies: Hashable, Sendable, JSON.Coded {
        indirect case appBskyFeedDefsThreadViewPost(Bluesky.AppBskyFeedDefsThreadViewPost)
        indirect case appBskyFeedDefsNotFoundPost(Bluesky.AppBskyFeedDefsNotFoundPost)
        indirect case appBskyFeedDefsBlockedPost(Bluesky.AppBskyFeedDefsBlockedPost)
        case other(JSON)
    }
}
