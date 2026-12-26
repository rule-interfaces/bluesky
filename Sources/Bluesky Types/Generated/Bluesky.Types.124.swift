public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedExternalViewArticlePublicationViewerState: Hashable, Sendable, JSON.Coded {
        public var subscription: Coder::Coder.Text<Bluesky.ATProtocol.URI>?
        @Named("knownSubscribers")
        public var knownSubscribers: [Bluesky.AppBskyActorDefsProfileViewBasic]?
        @Named("knownSubscriberCount")
        public var knownSubscriberCount: Int64?

        public init(subscription: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil, knownSubscribers: [Bluesky.AppBskyActorDefsProfileViewBasic]? = nil, knownSubscriberCount: Int64? = nil) {
            self.subscription = subscription
            self.knownSubscribers = knownSubscribers
            self.knownSubscriberCount = knownSubscriberCount
        }
    }
}
