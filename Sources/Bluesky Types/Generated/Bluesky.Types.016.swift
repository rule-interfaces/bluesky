public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsFeedViewPost: Hashable, Sendable, JSON.Coded {
        public var post: Bluesky.AppBskyFeedDefsPostView
        public var reply: Bluesky.AppBskyFeedDefsReplyRef?
        @Named("opThreadPostIndex")
        public var opThreadPostIndex: Int64?
        @Named("opThreadPostCount")
        public var opThreadPostCount: Int64?
        public var reason: Bluesky.AppBskyFeedDefsFeedViewPost.Reason?
        @Named("feedContext")
        public var feedContext: String?
        @Named("reqId")
        public var reqId: String?

        public init(
            post: Bluesky.AppBskyFeedDefsPostView,
            reply: Bluesky.AppBskyFeedDefsReplyRef? = nil,
            opThreadPostIndex: Int64? = nil,
            opThreadPostCount: Int64? = nil,
            reason: Bluesky.AppBskyFeedDefsFeedViewPost.Reason? = nil,
            feedContext: String? = nil,
            reqId: String? = nil
        ) {
            self.post = post
            self.reply = reply
            self.opThreadPostIndex = opThreadPostIndex
            self.opThreadPostCount = opThreadPostCount
            self.reason = reason
            self.feedContext = feedContext
            self.reqId = reqId
        }
    }
}

extension Bluesky.AppBskyFeedDefsFeedViewPost.Reason {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("app.bsky.feed.defs#reasonRepost") {
                    return .appBskyFeedDefsReasonRepost(try Bluesky.AppBskyFeedDefsReasonRepost.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.feed.defs#reasonPin") { return .appBskyFeedDefsReasonPin(try Bluesky.AppBskyFeedDefsReasonPin.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appBskyFeedDefsReasonRepost(let value): try Bluesky.AppBskyFeedDefsReasonRepost.coder.json(value)
                case .appBskyFeedDefsReasonPin(let value): try Bluesky.AppBskyFeedDefsReasonPin.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Bluesky.AppBskyFeedDefsFeedViewPost {
    public enum Reason: Hashable, Sendable, JSON.Coded {
        indirect case appBskyFeedDefsReasonRepost(Bluesky.AppBskyFeedDefsReasonRepost)
        indirect case appBskyFeedDefsReasonPin(Bluesky.AppBskyFeedDefsReasonPin)
        case other(JSON)
    }
}
