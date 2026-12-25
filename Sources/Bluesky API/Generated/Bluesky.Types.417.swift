import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedExternalViewGallery: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var title: String
        public var description: String
        public var items: [Bluesky.AppBskyEmbedExternalViewGalleryImage]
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
        @Named("photoCount")
        public var photoCount: Int64?
        public var viewer: Bluesky.AppBskyEmbedExternalViewGalleryViewerState?
        @Named("likeCount")
        public var likeCount: Int64?
        public var likers: [Bluesky.AppBskyActorDefsProfileViewBasic]?

        public init(
            uri: String,
            title: String,
            description: String,
            items: [Bluesky.AppBskyEmbedExternalViewGalleryImage],
            providerId: String? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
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
