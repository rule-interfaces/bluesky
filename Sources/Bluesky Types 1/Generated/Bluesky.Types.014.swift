public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsPostInteractionSettingsPref: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyActorDefsPostInteractionSettingsPref.TypeValue
        @Named("threadgateAllowRules")
        public var threadgateAllowRules: [Bluesky.AppBskyActorDefsPostInteractionSettingsPref.ThreadgateAllowRules]?
        @Named("postgateEmbeddingRules")
        public var postgateEmbeddingRules: [Bluesky.AppBskyFeedPostgateDisableRule]?

        public init(threadgateAllowRules: [Bluesky.AppBskyActorDefsPostInteractionSettingsPref.ThreadgateAllowRules]? = nil, postgateEmbeddingRules: [Bluesky.AppBskyFeedPostgateDisableRule]? = nil) {
            self.threadgateAllowRules = threadgateAllowRules
            self.postgateEmbeddingRules = postgateEmbeddingRules
            self.type = .appBskyActorDefsPostInteractionSettingsPref
        }

        private init(
            type: Bluesky.AppBskyActorDefsPostInteractionSettingsPref.TypeValue,
            threadgateAllowRules: [Bluesky.AppBskyActorDefsPostInteractionSettingsPref.ThreadgateAllowRules]?,
            postgateEmbeddingRules: [Bluesky.AppBskyFeedPostgateDisableRule]?
        ) {
            self.type = type
            self.threadgateAllowRules = threadgateAllowRules
            self.postgateEmbeddingRules = postgateEmbeddingRules
        }
    }
}

extension Bluesky.AppBskyActorDefsPostInteractionSettingsPref.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyActorDefsPostInteractionSettingsPref.ThreadgateAllowRules {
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

extension Bluesky.AppBskyActorDefsPostInteractionSettingsPref {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyActorDefsPostInteractionSettingsPref = "app.bsky.actor.defs#postInteractionSettingsPref"
    }
}

extension Bluesky.AppBskyActorDefsPostInteractionSettingsPref {
    public enum ThreadgateAllowRules: Hashable, Sendable, JSON.Coded {
        indirect case appBskyFeedThreadgateMentionRule(Bluesky.AppBskyFeedThreadgateMentionRule)
        indirect case appBskyFeedThreadgateFollowerRule(Bluesky.AppBskyFeedThreadgateFollowerRule)
        indirect case appBskyFeedThreadgateFollowingRule(Bluesky.AppBskyFeedThreadgateFollowingRule)
        indirect case appBskyFeedThreadgateListRule(Bluesky.AppBskyFeedThreadgateListRule)
        case other(JSON)
    }
}
