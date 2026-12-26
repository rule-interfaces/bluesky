public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsReasonPin: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyFeedDefsReasonPin.TypeValue

        public init() {
            self.type = .appBskyFeedDefsReasonPin
        }

        private init(type: Bluesky.AppBskyFeedDefsReasonPin.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.AppBskyFeedDefsReasonPin.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyFeedDefsReasonPin {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyFeedDefsReasonPin = "app.bsky.feed.defs#reasonPin"
    }
}
