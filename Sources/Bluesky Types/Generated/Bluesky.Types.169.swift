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
    public struct AppBskyEmbedExternalViewGallery: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var title: String
        public var description: String
        public var items: [Bluesky.AppBskyEmbedExternalViewGalleryImage]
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
        @Named("photoCount")
        public var photoCount: Int64?
        public var viewer: Bluesky.AppBskyEmbedExternalViewGalleryViewerState?
        @Named("likeCount")
        public var likeCount: Int64?
        public var likers: [Bluesky.AppBskyActorDefsProfileViewBasic]?

        public init(
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            title: String,
            description: String,
            items: [Bluesky.AppBskyEmbedExternalViewGalleryImage],
            providerId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            associatedRefs: [Bluesky.ComAtprotoRepoStrongRef]? = nil,
            associatedProfiles: [Bluesky.AppBskyActorDefsProfileViewBasic]? = nil,
            photoCount: Int64? = nil,
            viewer: Bluesky.AppBskyEmbedExternalViewGalleryViewerState? = nil,
            likeCount: Int64? = nil,
            likers: [Bluesky.AppBskyActorDefsProfileViewBasic]? = nil
        ) {
            self.uri = uri
            self.title = title
            self.description = description
            self.items = items
            self.providerId = providerId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.labels = labels
            self.associatedRefs = associatedRefs
            self.associatedProfiles = associatedProfiles
            self.photoCount = photoCount
            self.viewer = viewer
            self.likeCount = likeCount
            self.likers = likers
        }
    }
}
