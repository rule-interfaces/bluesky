public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsInteraction: Hashable, Sendable, JSON.Coded {
        public var item: Coder::Coder.Text<Bluesky.ATProtocol.URI>?
        public var event: Bluesky.AppBskyFeedDefsInteraction.Event?
        @Named("viewContext")
        public var viewContext: Bluesky.AppBskyFeedDefsInteraction.ViewContext?
        public var payload: JSON?
        @Named("feedContext")
        public var feedContext: String?
        @Named("reqId")
        public var reqId: String?

        public init(
            item: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil,
            event: Bluesky.AppBskyFeedDefsInteraction.Event? = nil,
            viewContext: Bluesky.AppBskyFeedDefsInteraction.ViewContext? = nil,
            payload: JSON? = nil,
            feedContext: String? = nil,
            reqId: String? = nil
        ) {
            self.item = item
            self.event = event
            self.viewContext = viewContext
            self.payload = payload
            self.feedContext = feedContext
            self.reqId = reqId
        }
    }
}

extension Bluesky.AppBskyFeedDefsInteraction.Event {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app.bsky.feed.defs#requestLess": .appBskyFeedDefsRequestLess
            case "app.bsky.feed.defs#requestMore": .appBskyFeedDefsRequestMore
            case "app.bsky.feed.defs#clickthroughItem": .appBskyFeedDefsClickthroughItem
            case "app.bsky.feed.defs#clickthroughAuthor": .appBskyFeedDefsClickthroughAuthor
            case "app.bsky.feed.defs#clickthroughReposter": .appBskyFeedDefsClickthroughReposter
            case "app.bsky.feed.defs#clickthroughEmbed": .appBskyFeedDefsClickthroughEmbed
            case "app.bsky.feed.defs#interactionSeen": .appBskyFeedDefsInteractionSeen
            case "app.bsky.feed.defs#interactionLike": .appBskyFeedDefsInteractionLike
            case "app.bsky.feed.defs#interactionRepost": .appBskyFeedDefsInteractionRepost
            case "app.bsky.feed.defs#interactionReply": .appBskyFeedDefsInteractionReply
            case "app.bsky.feed.defs#interactionQuote": .appBskyFeedDefsInteractionQuote
            case "app.bsky.feed.defs#interactionShare": .appBskyFeedDefsInteractionShare
            case "app.bsky.feed.defs#interactionFollow": .appBskyFeedDefsInteractionFollow
            case "app.bsky.feed.defs#interactionUnspecced": .appBskyFeedDefsInteractionUnspecced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appBskyFeedDefsRequestLess: "app.bsky.feed.defs#requestLess"
        case .appBskyFeedDefsRequestMore: "app.bsky.feed.defs#requestMore"
        case .appBskyFeedDefsClickthroughItem: "app.bsky.feed.defs#clickthroughItem"
        case .appBskyFeedDefsClickthroughAuthor: "app.bsky.feed.defs#clickthroughAuthor"
        case .appBskyFeedDefsClickthroughReposter: "app.bsky.feed.defs#clickthroughReposter"
        case .appBskyFeedDefsClickthroughEmbed: "app.bsky.feed.defs#clickthroughEmbed"
        case .appBskyFeedDefsInteractionSeen: "app.bsky.feed.defs#interactionSeen"
        case .appBskyFeedDefsInteractionLike: "app.bsky.feed.defs#interactionLike"
        case .appBskyFeedDefsInteractionRepost: "app.bsky.feed.defs#interactionRepost"
        case .appBskyFeedDefsInteractionReply: "app.bsky.feed.defs#interactionReply"
        case .appBskyFeedDefsInteractionQuote: "app.bsky.feed.defs#interactionQuote"
        case .appBskyFeedDefsInteractionShare: "app.bsky.feed.defs#interactionShare"
        case .appBskyFeedDefsInteractionFollow: "app.bsky.feed.defs#interactionFollow"
        case .appBskyFeedDefsInteractionUnspecced: "app.bsky.feed.defs#interactionUnspecced"
        case .other(let value): value
        }
    }
}

extension Bluesky.AppBskyFeedDefsInteraction.ViewContext {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "feed": .feed
            case "thread": .thread
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .feed: "feed"
        case .thread: "thread"
        case .other(let value): value
        }
    }
}

extension Bluesky.AppBskyFeedDefsInteraction {
    public enum Event: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appBskyFeedDefsRequestLess
        case appBskyFeedDefsRequestMore
        case appBskyFeedDefsClickthroughItem
        case appBskyFeedDefsClickthroughAuthor
        case appBskyFeedDefsClickthroughReposter
        case appBskyFeedDefsClickthroughEmbed
        case appBskyFeedDefsInteractionSeen
        case appBskyFeedDefsInteractionLike
        case appBskyFeedDefsInteractionRepost
        case appBskyFeedDefsInteractionReply
        case appBskyFeedDefsInteractionQuote
        case appBskyFeedDefsInteractionShare
        case appBskyFeedDefsInteractionFollow
        case appBskyFeedDefsInteractionUnspecced
        case other(String)
    }
}

extension Bluesky.AppBskyFeedDefsInteraction {
    public enum ViewContext: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case feed
        case thread
        case other(String)
    }
}
