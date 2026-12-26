public import Bluesky
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedExternalViewArticlePublicationMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyEmbedExternalViewArticlePublicationMember.TypeValue
        public var uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var title: String
        public var description: String
        @Named("providerId")
        public var providerId: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        @Named("associatedRefs")
        public var associatedRefs: [Bluesky.ComAtprotoRepoStrongRef]?
        @Named("associatedProfiles")
        public var associatedProfiles: [Bluesky.AppBskyActorDefsProfileViewBasic]?
        public var logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var image: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var theme: Bluesky.AppBskyEmbedExternalViewArticlePublicationTheme?
        public var viewer: Bluesky.AppBskyEmbedExternalViewArticlePublicationViewerState?
        @Named("subscriptionCount")
        public var subscriptionCount: Int64?
        public var subscribers: [Bluesky.AppBskyActorDefsProfileViewBasic]?

        public init(
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            title: String,
            description: String,
            providerId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            associatedRefs: [Bluesky.ComAtprotoRepoStrongRef]? = nil,
            associatedProfiles: [Bluesky.AppBskyActorDefsProfileViewBasic]? = nil,
            logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            image: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            theme: Bluesky.AppBskyEmbedExternalViewArticlePublicationTheme? = nil,
            viewer: Bluesky.AppBskyEmbedExternalViewArticlePublicationViewerState? = nil,
            subscriptionCount: Int64? = nil,
            subscribers: [Bluesky.AppBskyActorDefsProfileViewBasic]? = nil
        ) {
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
            self.type = .appBskyEmbedExternalViewArticlePublication
        }

        private init(
            type: Bluesky.AppBskyEmbedExternalViewArticlePublicationMember.TypeValue,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            title: String,
            description: String,
            providerId: String?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]?,
            associatedRefs: [Bluesky.ComAtprotoRepoStrongRef]?,
            associatedProfiles: [Bluesky.AppBskyActorDefsProfileViewBasic]?,
            logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            image: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            theme: Bluesky.AppBskyEmbedExternalViewArticlePublicationTheme?,
            viewer: Bluesky.AppBskyEmbedExternalViewArticlePublicationViewerState?,
            subscriptionCount: Int64?,
            subscribers: [Bluesky.AppBskyActorDefsProfileViewBasic]?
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

extension Bluesky.AppBskyEmbedExternalViewArticlePublicationMember.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyEmbedExternalViewArticlePublicationMember {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyEmbedExternalViewArticlePublication = "app.bsky.embed.external#viewArticlePublication"
    }
}
