import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsProfileViewBasicMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var did: String
        public var handle: String
        @Named("displayName")
        public var displayName: String?
        public var pronouns: String?
        public var avatar: String?
        public var banner: String?
        public var associated: Bluesky.AppBskyActorDefsProfileAssociated?
        public var viewer: Bluesky.AppBskyActorDefsViewerState?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        @Named("createdAt")
        public var createdAt: String?
        public var verification: Bluesky.AppBskyActorDefsVerificationState?
        public var status: Bluesky.AppBskyActorDefsStatusView?
        public var debug: JSON?

        public init(
            type: String,
            did: String,
            handle: String,
            displayName: String? = nil,
            pronouns: String? = nil,
            avatar: String? = nil,
            banner: String? = nil,
            associated: Bluesky.AppBskyActorDefsProfileAssociated? = nil,
            viewer: Bluesky.AppBskyActorDefsViewerState? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            createdAt: String? = nil,
            verification: Bluesky.AppBskyActorDefsVerificationState? = nil,
            status: Bluesky.AppBskyActorDefsStatusView? = nil,
            debug: JSON? = nil
        ) {
            self.type = type
            self.did = did
            self.handle = handle
            self.displayName = displayName
            self.pronouns = pronouns
            self.avatar = avatar
            self.banner = banner
            self.associated = associated
            self.viewer = viewer
            self.labels = labels
            self.createdAt = createdAt
            self.verification = verification
            self.status = status
            self.debug = debug
        }
    }
}
