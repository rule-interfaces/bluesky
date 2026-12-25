import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedExternalViewArticleMember: Hashable, Sendable, JSON.Coded {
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
        public var image: String?
        public var publisher: Bluesky.AppBskyEmbedExternalViewArticlePublication?
        @Named("readingTime")
        public var readingTime: Int64?
        public var viewer: Bluesky.AppBskyEmbedExternalViewArticleViewerState?
        @Named("likeCount")
        public var likeCount: Int64?
        public var likers: [Bluesky.AppBskyActorDefsProfileViewBasic]?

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
            image: String? = nil,
            publisher: Bluesky.AppBskyEmbedExternalViewArticlePublication? = nil,
            readingTime: Int64? = nil,
            viewer: Bluesky.AppBskyEmbedExternalViewArticleViewerState? = nil,
            likeCount: Int64? = nil,
            likers: [Bluesky.AppBskyActorDefsProfileViewBasic]? = nil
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
