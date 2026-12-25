import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyGraphDefsListViewMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var uri: String
        public var cid: String
        public var creator: Bluesky.AppBskyActorDefsProfileView
        public var name: String
        public var purpose: Bluesky.AppBskyGraphDefsListViewMember.Purpose
        @Named("indexedAt")
        public var indexedAt: String
        public var description: String?
        @Named("descriptionFacets")
        public var descriptionFacets: [Bluesky.AppBskyRichtextFacet]?
        public var avatar: String?
        @Named("listItemCount")
        public var listItemCount: Int64?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        public var viewer: Bluesky.AppBskyGraphDefsListViewerState?

        public init(
            type: String,
            uri: String,
            cid: String,
            creator: Bluesky.AppBskyActorDefsProfileView,
            name: String,
            purpose: Bluesky.AppBskyGraphDefsListViewMember.Purpose,
            indexedAt: String,
            description: String? = nil,
            descriptionFacets: [Bluesky.AppBskyRichtextFacet]? = nil,
            avatar: String? = nil,
            listItemCount: Int64? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            viewer: Bluesky.AppBskyGraphDefsListViewerState? = nil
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

extension Bluesky.AppBskyGraphDefsListViewMember {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case appBskyGraphDefsModlist
        case appBskyGraphDefsCuratelist
        case appBskyGraphDefsReferencelist
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "app.bsky.graph.defs#modlist": .appBskyGraphDefsModlist
                case "app.bsky.graph.defs#curatelist": .appBskyGraphDefsCuratelist
                case "app.bsky.graph.defs#referencelist": .appBskyGraphDefsReferencelist
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .appBskyGraphDefsModlist: "app.bsky.graph.defs#modlist"
            case .appBskyGraphDefsCuratelist: "app.bsky.graph.defs#curatelist"
            case .appBskyGraphDefsReferencelist: "app.bsky.graph.defs#referencelist"
            case .other(let value): value
            }
        }
    }
}
