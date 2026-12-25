import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyLabelerDefsLabelerView: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var uri: String
        public var cid: String
        public var creator: Bluesky.AppBskyActorDefsProfileView
        @Named("indexedAt")
        public var indexedAt: String
        @Named("likeCount")
        public var likeCount: Int64?
        public var viewer: Bluesky.AppBskyLabelerDefsLabelerViewerState?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?

        public init(
            type: String,
            uri: String,
            cid: String,
            creator: Bluesky.AppBskyActorDefsProfileView,
            indexedAt: String,
            likeCount: Int64? = nil,
            viewer: Bluesky.AppBskyLabelerDefsLabelerViewerState? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil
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
