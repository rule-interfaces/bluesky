public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsProfileViewDetailed: Hashable, Sendable, JSON.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        public var handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>
        @Named("displayName")
        public var displayName: String?
        public var description: String?
        public var pronouns: String?
        public var website: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var avatar: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var banner: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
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
        public var indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var viewer: Bluesky.AppBskyActorDefsViewerState?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        @Named("pinnedPost")
        public var pinnedPost: Bluesky.ComAtprotoRepoStrongRef?
        public var links: [Bluesky.AppBskyActorDefsProfileLinkView]?
        public var verification: Bluesky.AppBskyActorDefsVerificationState?
        public var status: Bluesky.AppBskyActorDefsStatusView?
        public var debug: JSON?

        public init(
            did: Coder::Coder.Text<W3C.DID>,
            handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>,
            displayName: String? = nil,
            description: String? = nil,
            pronouns: String? = nil,
            website: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            avatar: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            banner: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            followersCount: Int64? = nil,
            followsCount: Int64? = nil,
            postsCount: Int64? = nil,
            associated: Bluesky.AppBskyActorDefsProfileAssociated? = nil,
            joinedViaStarterPack: Bluesky.AppBskyGraphDefsStarterPackViewBasic? = nil,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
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
