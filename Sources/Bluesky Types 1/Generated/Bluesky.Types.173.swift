public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedThreadgateFollowerRule: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyFeedThreadgateFollowerRule.TypeValue

        public init() {
            self.type = .appBskyFeedThreadgateFollowerRule
        }

        private init(type: Bluesky.AppBskyFeedThreadgateFollowerRule.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.AppBskyFeedThreadgateFollowerRule.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyFeedThreadgateFollowerRule {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyFeedThreadgateFollowerRule = "app.bsky.feed.threadgate#followerRule"
    }
}
