public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedThreadgateListRule: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyFeedThreadgateListRule.TypeValue
        public var list: Coder::Coder.Text<Bluesky.ATProtocol.URI>

        public init(list: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.list = list
            self.type = .appBskyFeedThreadgateListRule
        }

        private init(type: Bluesky.AppBskyFeedThreadgateListRule.TypeValue, list: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.type = type
            self.list = list
        }
    }
}

extension Bluesky.AppBskyFeedThreadgateListRule.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyFeedThreadgateListRule {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyFeedThreadgateListRule = "app.bsky.feed.threadgate#listRule"
    }
}
