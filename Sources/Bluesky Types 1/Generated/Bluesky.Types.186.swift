public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsSkeletonReasonRepost: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyFeedDefsSkeletonReasonRepost.TypeValue
        public var repost: Coder::Coder.Text<Bluesky.ATProtocol.URI>

        public init(repost: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.repost = repost
            self.type = .appBskyFeedDefsSkeletonReasonRepost
        }

        private init(type: Bluesky.AppBskyFeedDefsSkeletonReasonRepost.TypeValue, repost: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.type = type
            self.repost = repost
        }
    }
}

extension Bluesky.AppBskyFeedDefsSkeletonReasonRepost.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyFeedDefsSkeletonReasonRepost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyFeedDefsSkeletonReasonRepost = "app.bsky.feed.defs#skeletonReasonRepost"
    }
}
