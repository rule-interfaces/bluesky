public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyGraphDefsListViewBasic: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        public var name: String
        public var purpose: Bluesky.AppBskyGraphDefsListViewBasic.Purpose
        public var avatar: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("listItemCount")
        public var listItemCount: Int64?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        public var viewer: Bluesky.AppBskyGraphDefsListViewerState?
        @Named("indexedAt")
        public var indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            name: String,
            purpose: Bluesky.AppBskyGraphDefsListViewBasic.Purpose,
            avatar: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            listItemCount: Int64? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            viewer: Bluesky.AppBskyGraphDefsListViewerState? = nil,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.uri = uri
            self.cid = cid
            self.name = name
            self.purpose = purpose
            self.avatar = avatar
            self.listItemCount = listItemCount
            self.labels = labels
            self.viewer = viewer
            self.indexedAt = indexedAt
        }
    }
}

extension Bluesky.AppBskyGraphDefsListViewBasic.Purpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app.bsky.graph.defs#modlist": .appBskyGraphDefsModlist
            case "app.bsky.graph.defs#curatelist": .appBskyGraphDefsCuratelist
            case "app.bsky.graph.defs#referencelist": .appBskyGraphDefsReferencelist
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appBskyGraphDefsModlist: "app.bsky.graph.defs#modlist"
        case .appBskyGraphDefsCuratelist: "app.bsky.graph.defs#curatelist"
        case .appBskyGraphDefsReferencelist: "app.bsky.graph.defs#referencelist"
        case .other(let value): value
        }
    }
}

extension Bluesky.AppBskyGraphDefsListViewBasic {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appBskyGraphDefsModlist
        case appBskyGraphDefsCuratelist
        case appBskyGraphDefsReferencelist
        case other(String)
    }
}
