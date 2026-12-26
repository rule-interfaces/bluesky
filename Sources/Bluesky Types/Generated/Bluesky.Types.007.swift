public import Bluesky
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_5646
public import JSON
import JSON_IETF_RFC_5646
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyDraftDefsDraft: Hashable, Sendable, JSON.Coded {
        public var posts: [Bluesky.AppBskyDraftDefsDraftPost]
        @Named("deviceId")
        public var deviceId: String?
        @Named("deviceName")
        public var deviceName: String?
        public var langs: [Coder::Coder.Text<IETF.RFC.`5646`.Tag>]?
        @Named("postgateEmbeddingRules")
        public var postgateEmbeddingRules: [Bluesky.AppBskyFeedPostgateDisableRule]?
        @Named("threadgateAllow")
        public var threadgateAllow: [Bluesky.AppBskyDraftDefsDraft.ThreadgateAllow]?

        public init(
            posts: [Bluesky.AppBskyDraftDefsDraftPost],
            deviceId: String? = nil,
            deviceName: String? = nil,
            langs: [Coder::Coder.Text<IETF.RFC.`5646`.Tag>]? = nil,
            postgateEmbeddingRules: [Bluesky.AppBskyFeedPostgateDisableRule]? = nil,
            threadgateAllow: [Bluesky.AppBskyDraftDefsDraft.ThreadgateAllow]? = nil
        ) {
            self.posts = posts
            self.deviceId = deviceId
            self.deviceName = deviceName
            self.langs = langs
            self.postgateEmbeddingRules = postgateEmbeddingRules
            self.threadgateAllow = threadgateAllow
        }
    }
}

extension Bluesky.AppBskyDraftDefsDraft.ThreadgateAllow {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("app.bsky.feed.threadgate#listRule") {
                    return .appBskyFeedThreadgateListRule(try Bluesky.AppBskyFeedThreadgateListRule.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.feed.threadgate#mentionRule") {
                    return .appBskyFeedThreadgateMentionRule(try Bluesky.AppBskyFeedThreadgateMentionRule.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.feed.threadgate#followerRule") {
                    return .appBskyFeedThreadgateFollowerRule(try Bluesky.AppBskyFeedThreadgateFollowerRule.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.feed.threadgate#followingRule") {
                    return .appBskyFeedThreadgateFollowingRule(try Bluesky.AppBskyFeedThreadgateFollowingRule.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appBskyFeedThreadgateMentionRule(let value): try Bluesky.AppBskyFeedThreadgateMentionRule.coder.json(value)
                case .appBskyFeedThreadgateFollowerRule(let value): try Bluesky.AppBskyFeedThreadgateFollowerRule.coder.json(value)
                case .appBskyFeedThreadgateFollowingRule(let value): try Bluesky.AppBskyFeedThreadgateFollowingRule.coder.json(value)
                case .appBskyFeedThreadgateListRule(let value): try Bluesky.AppBskyFeedThreadgateListRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Bluesky.AppBskyDraftDefsDraft {
    public enum ThreadgateAllow: Hashable, Sendable, JSON.Coded {
        indirect case appBskyFeedThreadgateMentionRule(Bluesky.AppBskyFeedThreadgateMentionRule)
        indirect case appBskyFeedThreadgateFollowerRule(Bluesky.AppBskyFeedThreadgateFollowerRule)
        indirect case appBskyFeedThreadgateFollowingRule(Bluesky.AppBskyFeedThreadgateFollowingRule)
        indirect case appBskyFeedThreadgateListRule(Bluesky.AppBskyFeedThreadgateListRule)
        case other(JSON)
    }
}
