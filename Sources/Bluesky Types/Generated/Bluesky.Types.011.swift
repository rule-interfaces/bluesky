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
    public struct AppBskyEmbedExternalViewArticleMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyEmbedExternalViewArticleMember.TypeValue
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
        public var image: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var publisher: Bluesky.AppBskyEmbedExternalViewArticlePublication?
        @Named("readingTime")
        public var readingTime: Int64?
        public var viewer: Bluesky.AppBskyEmbedExternalViewArticleViewerState?
        @Named("likeCount")
        public var likeCount: Int64?
        public var likers: [Bluesky.AppBskyActorDefsProfileViewBasic]?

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
            image: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            publisher: Bluesky.AppBskyEmbedExternalViewArticlePublication? = nil,
            readingTime: Int64? = nil,
            viewer: Bluesky.AppBskyEmbedExternalViewArticleViewerState? = nil,
            likeCount: Int64? = nil,
            likers: [Bluesky.AppBskyActorDefsProfileViewBasic]? = nil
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
            self.image = image
            self.publisher = publisher
            self.readingTime = readingTime
            self.viewer = viewer
            self.likeCount = likeCount
            self.likers = likers
            self.type = .appBskyEmbedExternalViewArticle
        }

        private init(
            type: Bluesky.AppBskyEmbedExternalViewArticleMember.TypeValue,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            title: String,
            description: String,
            providerId: String?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]?,
            associatedRefs: [Bluesky.ComAtprotoRepoStrongRef]?,
            associatedProfiles: [Bluesky.AppBskyActorDefsProfileViewBasic]?,
            image: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            publisher: Bluesky.AppBskyEmbedExternalViewArticlePublication?,
            readingTime: Int64?,
            viewer: Bluesky.AppBskyEmbedExternalViewArticleViewerState?,
            likeCount: Int64?,
            likers: [Bluesky.AppBskyActorDefsProfileViewBasic]?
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
            self.image = image
            self.publisher = publisher
            self.readingTime = readingTime
            self.viewer = viewer
            self.likeCount = likeCount
            self.likers = likers
        }
    }
}

extension Bluesky.AppBskyEmbedExternalViewArticleMember.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyEmbedExternalViewArticleMember {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyEmbedExternalViewArticle = "app.bsky.embed.external#viewArticle"
    }
}
