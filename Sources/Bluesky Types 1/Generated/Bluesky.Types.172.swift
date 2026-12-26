public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedThreadgateMentionRule: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyFeedThreadgateMentionRule.TypeValue

        public init() {
            self.type = .appBskyFeedThreadgateMentionRule
        }

        private init(type: Bluesky.AppBskyFeedThreadgateMentionRule.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.AppBskyFeedThreadgateMentionRule.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyFeedThreadgateMentionRule {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyFeedThreadgateMentionRule = "app.bsky.feed.threadgate#mentionRule"
    }
}
