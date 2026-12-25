import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsProfileView: Hashable, Sendable, JSON.Coded {
        public var did: String
        public var handle: String
        @Named("displayName")
        public var displayName: String?
        public var pronouns: String?
        public var description: String?
        public var avatar: String?
        public var banner: String?
        public var associated: Bluesky.AppBskyActorDefsProfileAssociated?
        @Named("indexedAt")
        public var indexedAt: String?
        @Named("createdAt")
        public var createdAt: String?
        public var viewer: Bluesky.AppBskyActorDefsViewerState?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        public var verification: Bluesky.AppBskyActorDefsVerificationState?
        public var status: Bluesky.AppBskyActorDefsStatusView?
        public var debug: JSON?

        public init(
            did: String,
            handle: String,
            displayName: String? = nil,
            pronouns: String? = nil,
            description: String? = nil,
            avatar: String? = nil,
            banner: String? = nil,
            associated: Bluesky.AppBskyActorDefsProfileAssociated? = nil,
            indexedAt: String? = nil,
            createdAt: String? = nil,
            viewer: Bluesky.AppBskyActorDefsViewerState? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            verification: Bluesky.AppBskyActorDefsVerificationState? = nil,
            status: Bluesky.AppBskyActorDefsStatusView? = nil,
            debug: JSON? = nil
        ) {
            self.did = did
            self.handle = handle
            self.displayName = displayName
            self.pronouns = pronouns
            self.description = description
            self.avatar = avatar
            self.banner = banner
            self.associated = associated
            self.indexedAt = indexedAt
            self.createdAt = createdAt
            self.viewer = viewer
            self.labels = labels
            self.verification = verification
            self.status = status
            self.debug = debug
        }
    }
}
