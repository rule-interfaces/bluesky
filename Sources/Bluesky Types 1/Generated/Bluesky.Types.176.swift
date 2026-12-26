public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedPostgateDisableRule: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyFeedPostgateDisableRule.TypeValue

        public init() {
            self.type = .appBskyFeedPostgateDisableRule
        }

        private init(type: Bluesky.AppBskyFeedPostgateDisableRule.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.AppBskyFeedPostgateDisableRule.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyFeedPostgateDisableRule {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyFeedPostgateDisableRule = "app.bsky.feed.postgate#disableRule"
    }
}
