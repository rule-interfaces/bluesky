import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedExternalViewArticlePublicationMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var uri: String
        public var title: String
        public var description: String
        @Named("providerId")
        public var providerId: String?
        @Named("createdAt")
        public var createdAt: String?
        @Named("updatedAt")
        public var updatedAt: String?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        @Named("associatedRefs")
        public var associatedRefs: [Bluesky.ComAtprotoRepoStrongRef]?
        @Named("associatedProfiles")
        public var associatedProfiles: [Bluesky.AppBskyActorDefsProfileViewBasic]?
        public var logo: String?
        public var image: String?
        public var theme: Bluesky.AppBskyEmbedExternalViewArticlePublicationTheme?
        public var viewer: Bluesky.AppBskyEmbedExternalViewArticlePublicationViewerState?
        @Named("subscriptionCount")
        public var subscriptionCount: Int64?
        public var subscribers: [Bluesky.AppBskyActorDefsProfileViewBasic]?

        public init(
            type: String,
            uri: String,
            title: String,
            description: String,
            providerId: String? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            associatedRefs: [Bluesky.ComAtprotoRepoStrongRef]? = nil,
            associatedProfiles: [Bluesky.AppBskyActorDefsProfileViewBasic]? = nil,
            logo: String? = nil,
            image: String? = nil,
            theme: Bluesky.AppBskyEmbedExternalViewArticlePublicationTheme? = nil,
            viewer: Bluesky.AppBskyEmbedExternalViewArticlePublicationViewerState? = nil,
            subscriptionCount: Int64? = nil,
            subscribers: [Bluesky.AppBskyActorDefsProfileViewBasic]? = nil
        ) {
            self.type = type
            self.uri = uri
            self.title = title
            self.description = description
            self.providerId = providerId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.labels = labels
            self.associatedRefs = associatedRefs
            self.associatedProfiles = associatedProfiles
            self.logo = logo
            self.image = image
            self.theme = theme
            self.viewer = viewer
            self.subscriptionCount = subscriptionCount
            self.subscribers = subscribers
        }
    }
}
