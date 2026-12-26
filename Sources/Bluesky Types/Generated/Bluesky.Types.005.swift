public import Bluesky
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyBookmarkDefsBookmarkView: Hashable, Sendable, JSON.Coded {
        public var subject: Bluesky.ComAtprotoRepoStrongRef
        public var item: Bluesky.AppBskyBookmarkDefsBookmarkView.Item
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(subject: Bluesky.ComAtprotoRepoStrongRef, item: Bluesky.AppBskyBookmarkDefsBookmarkView.Item, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.subject = subject
            self.item = item
            self.createdAt = createdAt
        }
    }
}

extension Bluesky.AppBskyBookmarkDefsBookmarkView.Item {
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
                case .appBskyFeedDefsBlockedPost(let value): try Bluesky.AppBskyFeedDefsBlockedPost.coder.json(value)
                case .appBskyFeedDefsNotFoundPost(let value): try Bluesky.AppBskyFeedDefsNotFoundPost.coder.json(value)
                case .appBskyFeedDefsPostViewMember(let value): try Bluesky.AppBskyFeedDefsPostViewMember.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Bluesky.AppBskyBookmarkDefsBookmarkView {
    public enum Item: Hashable, Sendable, JSON.Coded {
        indirect case appBskyFeedDefsBlockedPost(Bluesky.AppBskyFeedDefsBlockedPost)
        indirect case appBskyFeedDefsNotFoundPost(Bluesky.AppBskyFeedDefsNotFoundPost)
        indirect case appBskyFeedDefsPostViewMember(Bluesky.AppBskyFeedDefsPostViewMember)
        case other(JSON)
    }
}
