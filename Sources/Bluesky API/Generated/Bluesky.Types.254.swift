import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsReplyRef: Hashable, Sendable, JSON.Coded {
        public var root: Bluesky.AppBskyFeedDefsReplyRef.Root
        public var parent: Bluesky.AppBskyFeedDefsReplyRef.Parent
        @Named("grandparentAuthor")
        public var grandparentAuthor: Bluesky.AppBskyActorDefsProfileViewBasic?

        public init(root: Bluesky.AppBskyFeedDefsReplyRef.Root, parent: Bluesky.AppBskyFeedDefsReplyRef.Parent, grandparentAuthor: Bluesky.AppBskyActorDefsProfileViewBasic? = nil) {
            self.root = root
            self.parent = parent
            self.grandparentAuthor = grandparentAuthor
        }
    }
}

extension Bluesky.AppBskyFeedDefsReplyRef {
    public enum Root: Hashable, Sendable, JSON.Coded {
        indirect case appBskyFeedDefsPostViewMember(Bluesky.AppBskyFeedDefsPostViewMember)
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
                    if json.isObject && json["$type"] == .string("app.bsky.feed.defs#postView") {
                        return .appBskyFeedDefsPostViewMember(try Bluesky.AppBskyFeedDefsPostViewMember.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .appBskyFeedDefsPostViewMember(let value): try Bluesky.AppBskyFeedDefsPostViewMember.coder.json(value)
                    case .appBskyFeedDefsNotFoundPost(let value): try Bluesky.AppBskyFeedDefsNotFoundPost.coder.json(value)
                    case .appBskyFeedDefsBlockedPost(let value): try Bluesky.AppBskyFeedDefsBlockedPost.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Bluesky.AppBskyFeedDefsReplyRef {
    public enum Parent: Hashable, Sendable, JSON.Coded {
        indirect case appBskyFeedDefsPostViewMember(Bluesky.AppBskyFeedDefsPostViewMember)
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
                    if json.isObject && json["$type"] == .string("app.bsky.feed.defs#postView") {
                        return .appBskyFeedDefsPostViewMember(try Bluesky.AppBskyFeedDefsPostViewMember.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .appBskyFeedDefsPostViewMember(let value): try Bluesky.AppBskyFeedDefsPostViewMember.coder.json(value)
                    case .appBskyFeedDefsNotFoundPost(let value): try Bluesky.AppBskyFeedDefsNotFoundPost.coder.json(value)
                    case .appBskyFeedDefsBlockedPost(let value): try Bluesky.AppBskyFeedDefsBlockedPost.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
