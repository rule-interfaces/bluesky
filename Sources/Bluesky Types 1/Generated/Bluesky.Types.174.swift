public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedThreadgateFollowingRule: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyFeedThreadgateFollowingRule.TypeValue

        public init() {
            self.type = .appBskyFeedThreadgateFollowingRule
        }

        private init(type: Bluesky.AppBskyFeedThreadgateFollowingRule.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.AppBskyFeedThreadgateFollowingRule.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyFeedThreadgateFollowingRule {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyFeedThreadgateFollowingRule = "app.bsky.feed.threadgate#followingRule"
    }
}
