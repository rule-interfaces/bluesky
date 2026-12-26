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
    public struct AppBskyActorDefsProfileViewBasicMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyActorDefsProfileViewBasicMember.TypeValue
        public var did: Coder::Coder.Text<W3C.DID>
        public var handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>
        @Named("displayName")
        public var displayName: String?
        public var pronouns: String?
        public var avatar: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var banner: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var associated: Bluesky.AppBskyActorDefsProfileAssociated?
        public var viewer: Bluesky.AppBskyActorDefsViewerState?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var verification: Bluesky.AppBskyActorDefsVerificationState?
        public var status: Bluesky.AppBskyActorDefsStatusView?
        public var debug: JSON?

        public init(
            did: Coder::Coder.Text<W3C.DID>,
            handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>,
            displayName: String? = nil,
            pronouns: String? = nil,
            avatar: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            banner: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            associated: Bluesky.AppBskyActorDefsProfileAssociated? = nil,
            viewer: Bluesky.AppBskyActorDefsViewerState? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            verification: Bluesky.AppBskyActorDefsVerificationState? = nil,
            status: Bluesky.AppBskyActorDefsStatusView? = nil,
            debug: JSON? = nil
        ) {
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
            self.type = .appBskyActorDefsProfileViewBasic
        }

        private init(
            type: Bluesky.AppBskyActorDefsProfileViewBasicMember.TypeValue,
            did: Coder::Coder.Text<W3C.DID>,
            handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>,
            displayName: String?,
            pronouns: String?,
            avatar: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            banner: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            associated: Bluesky.AppBskyActorDefsProfileAssociated?,
            viewer: Bluesky.AppBskyActorDefsViewerState?,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            verification: Bluesky.AppBskyActorDefsVerificationState?,
            status: Bluesky.AppBskyActorDefsStatusView?,
            debug: JSON?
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

extension Bluesky.AppBskyActorDefsProfileViewBasicMember.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyActorDefsProfileViewBasicMember {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyActorDefsProfileViewBasic = "app.bsky.actor.defs#profileViewBasic"
    }
}
