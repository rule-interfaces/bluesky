import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsRecordViewDetail: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var cid: String
        public var value: JSON
        public var blobs: [Bluesky.ToolsOzoneModerationDefsBlobView]
        @Named("indexedAt")
        public var indexedAt: String
        public var moderation: Bluesky.ToolsOzoneModerationDefsModerationDetail
        public var repo: Bluesky.ToolsOzoneModerationDefsRepoView
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?

        public init(
            uri: String,
            cid: String,
            value: JSON,
            blobs: [Bluesky.ToolsOzoneModerationDefsBlobView],
            indexedAt: String,
            moderation: Bluesky.ToolsOzoneModerationDefsModerationDetail,
            repo: Bluesky.ToolsOzoneModerationDefsRepoView,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil
        ) {
            self.uri = uri
            self.cid = cid
            self.value = value
            self.blobs = blobs
            self.indexedAt = indexedAt
            self.moderation = moderation
            self.repo = repo
            self.labels = labels
        }
    }
}
