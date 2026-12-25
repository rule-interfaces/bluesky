import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedExternalViewLivestreamMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var uri: String
        public var title: String
        public var description: String
        public var active: Bool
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
        @Named("startedAt")
        public var startedAt: String?
        @Named("endedAt")
        public var endedAt: String?
        @Named("lastSeenAt")
        public var lastSeenAt: String?

        public init(
            type: String,
            uri: String,
            title: String,
            description: String,
            active: Bool,
            providerId: String? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            associatedRefs: [Bluesky.ComAtprotoRepoStrongRef]? = nil,
            associatedProfiles: [Bluesky.AppBskyActorDefsProfileViewBasic]? = nil,
            image: String? = nil,
            startedAt: String? = nil,
            endedAt: String? = nil,
            lastSeenAt: String? = nil
        ) {
            self.type = type
            self.uri = uri
            self.title = title
            self.description = description
            self.active = active
            self.providerId = providerId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.labels = labels
            self.associatedRefs = associatedRefs
            self.associatedProfiles = associatedProfiles
            self.image = image
            self.startedAt = startedAt
            self.endedAt = endedAt
            self.lastSeenAt = lastSeenAt
        }
    }
}
