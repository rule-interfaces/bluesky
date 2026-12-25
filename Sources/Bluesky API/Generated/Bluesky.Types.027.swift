import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsGeneratorView: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var cid: String
        public var did: String
        public var creator: Bluesky.AppBskyActorDefsProfileView
        @Named("displayName")
        public var displayName: String
        @Named("indexedAt")
        public var indexedAt: String
        public var description: String?
        @Named("descriptionFacets")
        public var descriptionFacets: [Bluesky.AppBskyRichtextFacet]?
        public var avatar: String?
        @Named("likeCount")
        public var likeCount: Int64?
        @Named("acceptsInteractions")
        public var acceptsInteractions: Bool?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        public var viewer: Bluesky.AppBskyFeedDefsGeneratorViewerState?
        @Named("contentMode")
        public var contentMode: Bluesky.AppBskyFeedDefsGeneratorView.ContentMode?

        public init(
            uri: String,
            cid: String,
            did: String,
            creator: Bluesky.AppBskyActorDefsProfileView,
            displayName: String,
            indexedAt: String,
            description: String? = nil,
            descriptionFacets: [Bluesky.AppBskyRichtextFacet]? = nil,
            avatar: String? = nil,
            likeCount: Int64? = nil,
            acceptsInteractions: Bool? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            viewer: Bluesky.AppBskyFeedDefsGeneratorViewerState? = nil,
            contentMode: Bluesky.AppBskyFeedDefsGeneratorView.ContentMode? = nil
        ) {
            self.uri = uri
            self.cid = cid
            self.did = did
            self.creator = creator
            self.displayName = displayName
            self.indexedAt = indexedAt
            self.description = description
            self.descriptionFacets = descriptionFacets
            self.avatar = avatar
            self.likeCount = likeCount
            self.acceptsInteractions = acceptsInteractions
            self.labels = labels
            self.viewer = viewer
            self.contentMode = contentMode
        }
    }
}

extension Bluesky.AppBskyFeedDefsGeneratorView {
    public enum ContentMode: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case appBskyFeedDefsContentModeUnspecified
        case appBskyFeedDefsContentModeVideo
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "app.bsky.feed.defs#contentModeUnspecified": .appBskyFeedDefsContentModeUnspecified
                case "app.bsky.feed.defs#contentModeVideo": .appBskyFeedDefsContentModeVideo
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .appBskyFeedDefsContentModeUnspecified: "app.bsky.feed.defs#contentModeUnspecified"
            case .appBskyFeedDefsContentModeVideo: "app.bsky.feed.defs#contentModeVideo"
            case .other(let value): value
            }
        }
    }
}
