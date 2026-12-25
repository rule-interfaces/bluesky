import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyGraphDefsListViewBasic: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var cid: String
        public var name: String
        public var purpose: Bluesky.AppBskyGraphDefsListViewBasic.Purpose
        public var avatar: String?
        @Named("listItemCount")
        public var listItemCount: Int64?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        public var viewer: Bluesky.AppBskyGraphDefsListViewerState?
        @Named("indexedAt")
        public var indexedAt: String?

        public init(
            uri: String,
            cid: String,
            name: String,
            purpose: Bluesky.AppBskyGraphDefsListViewBasic.Purpose,
            avatar: String? = nil,
            listItemCount: Int64? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            viewer: Bluesky.AppBskyGraphDefsListViewerState? = nil,
            indexedAt: String? = nil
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

extension Bluesky.AppBskyGraphDefsListViewBasic {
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
