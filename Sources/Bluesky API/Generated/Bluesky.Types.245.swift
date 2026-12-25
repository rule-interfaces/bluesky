import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedExternalViewExternal: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var title: String
        public var description: String
        public var thumb: String?
        @Named("createdAt")
        public var createdAt: String?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("readingTime")
        public var readingTime: Int64?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        public var source: Bluesky.AppBskyEmbedExternalViewExternalSource?
        @Named("associatedRefs")
        public var associatedRefs: [Bluesky.ComAtprotoRepoStrongRef]?
        @Named("associatedProfiles")
        public var associatedProfiles: [Bluesky.AppBskyActorDefsProfileViewBasic]?

        public init(
            uri: String,
            title: String,
            description: String,
            thumb: String? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            readingTime: Int64? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            source: Bluesky.AppBskyEmbedExternalViewExternalSource? = nil,
            associatedRefs: [Bluesky.ComAtprotoRepoStrongRef]? = nil,
            associatedProfiles: [Bluesky.AppBskyActorDefsProfileViewBasic]? = nil
        ) {
            self.uri = uri
            self.title = title
            self.description = description
            self.thumb = thumb
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.readingTime = readingTime
            self.labels = labels
            self.source = source
            self.associatedRefs = associatedRefs
            self.associatedProfiles = associatedProfiles
        }
    }
}
