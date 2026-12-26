public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsReasonRepost: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyFeedDefsReasonRepost.TypeValue
        public var by: Bluesky.AppBskyActorDefsProfileViewBasic
        @Named("indexedAt")
        public var indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>?
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>?

        public init(
            by: Bluesky.AppBskyActorDefsProfileViewBasic,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil
        ) {
            self.by = by
            self.indexedAt = indexedAt
            self.uri = uri
            self.cid = cid
            self.type = .appBskyFeedDefsReasonRepost
        }

        private init(
            type: Bluesky.AppBskyFeedDefsReasonRepost.TypeValue,
            by: Bluesky.AppBskyActorDefsProfileViewBasic,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>?,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>?
        ) {
            self.type = type
            self.by = by
            self.indexedAt = indexedAt
            self.uri = uri
            self.cid = cid
        }
    }
}

extension Bluesky.AppBskyFeedDefsReasonRepost.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyFeedDefsReasonRepost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyFeedDefsReasonRepost = "app.bsky.feed.defs#reasonRepost"
    }
}
