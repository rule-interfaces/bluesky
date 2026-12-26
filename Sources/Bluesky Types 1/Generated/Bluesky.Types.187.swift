public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsSkeletonReasonPin: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyFeedDefsSkeletonReasonPin.TypeValue

        public init() {
            self.type = .appBskyFeedDefsSkeletonReasonPin
        }

        private init(type: Bluesky.AppBskyFeedDefsSkeletonReasonPin.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.AppBskyFeedDefsSkeletonReasonPin.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyFeedDefsSkeletonReasonPin {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyFeedDefsSkeletonReasonPin = "app.bsky.feed.defs#skeletonReasonPin"
    }
}
