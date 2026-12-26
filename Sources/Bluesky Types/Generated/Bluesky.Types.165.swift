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

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyGraphDefsListViewMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyGraphDefsListViewMember.TypeValue
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        public var creator: Bluesky.AppBskyActorDefsProfileView
        public var name: String
        public var purpose: Bluesky.AppBskyGraphDefsListViewMember.Purpose
        @Named("indexedAt")
        public var indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        @Named("descriptionFacets")
        public var descriptionFacets: [Bluesky.AppBskyRichtextFacet]?
        public var avatar: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("listItemCount")
        public var listItemCount: Int64?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        public var viewer: Bluesky.AppBskyGraphDefsListViewerState?

        public init(
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            creator: Bluesky.AppBskyActorDefsProfileView,
            name: String,
            purpose: Bluesky.AppBskyGraphDefsListViewMember.Purpose,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            descriptionFacets: [Bluesky.AppBskyRichtextFacet]? = nil,
            avatar: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            listItemCount: Int64? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            viewer: Bluesky.AppBskyGraphDefsListViewerState? = nil
        ) {
            self.uri = uri
            self.cid = cid
            self.creator = creator
            self.name = name
            self.purpose = purpose
            self.indexedAt = indexedAt
            self.description = description
            self.descriptionFacets = descriptionFacets
            self.avatar = avatar
            self.listItemCount = listItemCount
            self.labels = labels
            self.viewer = viewer
            self.type = .appBskyGraphDefsListView
        }

        private init(
            type: Bluesky.AppBskyGraphDefsListViewMember.TypeValue,
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            creator: Bluesky.AppBskyActorDefsProfileView,
            name: String,
            purpose: Bluesky.AppBskyGraphDefsListViewMember.Purpose,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?,
            descriptionFacets: [Bluesky.AppBskyRichtextFacet]?,
            avatar: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            listItemCount: Int64?,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]?,
            viewer: Bluesky.AppBskyGraphDefsListViewerState?
        ) {
            self.type = type
            self.uri = uri
            self.cid = cid
            self.creator = creator
            self.name = name
            self.purpose = purpose
            self.indexedAt = indexedAt
            self.description = description
            self.descriptionFacets = descriptionFacets
            self.avatar = avatar
            self.listItemCount = listItemCount
            self.labels = labels
            self.viewer = viewer
        }
    }
}

extension Bluesky.AppBskyGraphDefsListViewMember.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyGraphDefsListViewMember.Purpose {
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

extension Bluesky.AppBskyGraphDefsListViewMember {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyGraphDefsListView = "app.bsky.graph.defs#listView"
    }
}

extension Bluesky.AppBskyGraphDefsListViewMember {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appBskyGraphDefsModlist
        case appBskyGraphDefsCuratelist
        case appBskyGraphDefsReferencelist
        case other(String)
    }
}
