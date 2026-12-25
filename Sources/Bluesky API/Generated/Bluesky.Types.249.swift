import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedExternalViewArticlePublicationViewerState: Hashable, Sendable, JSON.Coded {
        public var subscription: String?
        @Named("knownSubscribers")
        public var knownSubscribers: [Bluesky.AppBskyActorDefsProfileViewBasic]?
        @Named("knownSubscriberCount")
        public var knownSubscriberCount: Int64?

        public init(subscription: String? = nil, knownSubscribers: [Bluesky.AppBskyActorDefsProfileViewBasic]? = nil, knownSubscriberCount: Int64? = nil) {
            self.subscription = subscription
            self.knownSubscribers = knownSubscribers
            self.knownSubscriberCount = knownSubscriberCount
        }
    }
}
