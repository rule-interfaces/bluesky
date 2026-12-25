import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsProfileViewDetailed: Hashable, Sendable, JSON.Coded {
        public var did: String
        public var handle: String
        @Named("displayName")
        public var displayName: String?
        public var description: String?
        public var pronouns: String?
        public var website: String?
        public var avatar: String?
        public var banner: String?
        @Named("followersCount")
        public var followersCount: Int64?
        @Named("followsCount")
        public var followsCount: Int64?
        @Named("postsCount")
        public var postsCount: Int64?
        public var associated: Bluesky.AppBskyActorDefsProfileAssociated?
        @Named("joinedViaStarterPack")
        public var joinedViaStarterPack: Bluesky.AppBskyGraphDefsStarterPackViewBasic?
        @Named("indexedAt")
        public var indexedAt: String?
        @Named("createdAt")
        public var createdAt: String?
        public var viewer: Bluesky.AppBskyActorDefsViewerState?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        @Named("pinnedPost")
        public var pinnedPost: Bluesky.ComAtprotoRepoStrongRef?
        public var links: [Bluesky.AppBskyActorDefsProfileLinkView]?
        public var verification: Bluesky.AppBskyActorDefsVerificationState?
        public var status: Bluesky.AppBskyActorDefsStatusView?
        public var debug: JSON?

        public init(
            did: String,
            handle: String,
            displayName: String? = nil,
            description: String? = nil,
            pronouns: String? = nil,
            website: String? = nil,
            avatar: String? = nil,
            banner: String? = nil,
            followersCount: Int64? = nil,
            followsCount: Int64? = nil,
            postsCount: Int64? = nil,
            associated: Bluesky.AppBskyActorDefsProfileAssociated? = nil,
            joinedViaStarterPack: Bluesky.AppBskyGraphDefsStarterPackViewBasic? = nil,
            indexedAt: String? = nil,
            createdAt: String? = nil,
            viewer: Bluesky.AppBskyActorDefsViewerState? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            pinnedPost: Bluesky.ComAtprotoRepoStrongRef? = nil,
            links: [Bluesky.AppBskyActorDefsProfileLinkView]? = nil,
            verification: Bluesky.AppBskyActorDefsVerificationState? = nil,
            status: Bluesky.AppBskyActorDefsStatusView? = nil,
            debug: JSON? = nil
        ) {
            self.did = did
            self.handle = handle
            self.displayName = displayName
            self.description = description
            self.pronouns = pronouns
            self.website = website
            self.avatar = avatar
            self.banner = banner
            self.followersCount = followersCount
            self.followsCount = followsCount
            self.postsCount = postsCount
            self.associated = associated
            self.joinedViaStarterPack = joinedViaStarterPack
            self.indexedAt = indexedAt
            self.createdAt = createdAt
            self.viewer = viewer
            self.labels = labels
            self.pinnedPost = pinnedPost
            self.links = links
            self.verification = verification
            self.status = status
            self.debug = debug
        }
    }
}
