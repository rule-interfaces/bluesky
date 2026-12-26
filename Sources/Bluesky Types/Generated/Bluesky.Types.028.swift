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
    public struct AppBskyLabelerDefsLabelerView: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyLabelerDefsLabelerView.TypeValue
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        public var creator: Bluesky.AppBskyActorDefsProfileView
        @Named("indexedAt")
        public var indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("likeCount")
        public var likeCount: Int64?
        public var viewer: Bluesky.AppBskyLabelerDefsLabelerViewerState?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?

        public init(
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            creator: Bluesky.AppBskyActorDefsProfileView,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            likeCount: Int64? = nil,
            viewer: Bluesky.AppBskyLabelerDefsLabelerViewerState? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil
        ) {
            self.uri = uri
            self.cid = cid
            self.creator = creator
            self.indexedAt = indexedAt
            self.likeCount = likeCount
            self.viewer = viewer
            self.labels = labels
            self.type = .appBskyLabelerDefsLabelerView
        }

        private init(
            type: Bluesky.AppBskyLabelerDefsLabelerView.TypeValue,
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            creator: Bluesky.AppBskyActorDefsProfileView,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            likeCount: Int64?,
            viewer: Bluesky.AppBskyLabelerDefsLabelerViewerState?,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        ) {
            self.type = type
            self.uri = uri
            self.cid = cid
            self.creator = creator
            self.indexedAt = indexedAt
            self.likeCount = likeCount
            self.viewer = viewer
            self.labels = labels
        }
    }
}

extension Bluesky.AppBskyLabelerDefsLabelerView.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyLabelerDefsLabelerView {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyLabelerDefsLabelerView = "app.bsky.labeler.defs#labelerView"
    }
}
