public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsStatusView: Hashable, Sendable, JSON.Coded {
        public let status: Bluesky.AppBskyActorDefsStatusView.Status
        public var record: JSON
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>?
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>?
        public var embed: Bluesky.AppBskyEmbedExternalViewMember?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("isActive")
        public var isActive: Bool?
        @Named("isDisabled")
        public var isDisabled: Bool?

        public init(
            record: JSON,
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil,
            embed: Bluesky.AppBskyEmbedExternalViewMember? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isActive: Bool? = nil,
            isDisabled: Bool? = nil
        ) {
            self.record = record
            self.uri = uri
            self.cid = cid
            self.embed = embed
            self.labels = labels
            self.expiresAt = expiresAt
            self.isActive = isActive
            self.isDisabled = isDisabled
            self.status = .appBskyActorStatusLive
        }

        private init(
            status: Bluesky.AppBskyActorDefsStatusView.Status,
            record: JSON,
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>?,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>?,
            embed: Bluesky.AppBskyEmbedExternalViewMember?,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]?,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            isActive: Bool?,
            isDisabled: Bool?
        ) {
            self.status = status
            self.record = record
            self.uri = uri
            self.cid = cid
            self.embed = embed
            self.labels = labels
            self.expiresAt = expiresAt
            self.isActive = isActive
            self.isDisabled = isDisabled
        }
    }
}

extension Bluesky.AppBskyActorDefsStatusView.Status {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyActorDefsStatusView {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyActorStatusLive = "app.bsky.actor.status#live"
    }
}
