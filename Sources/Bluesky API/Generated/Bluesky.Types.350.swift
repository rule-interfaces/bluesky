import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsRecordView: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var uri: String
        public var cid: String
        public var value: JSON
        @Named("blobCids")
        public var blobCids: [String]
        @Named("indexedAt")
        public var indexedAt: String
        public var moderation: Bluesky.ToolsOzoneModerationDefsModeration
        public var repo: Bluesky.ToolsOzoneModerationDefsRepoView

        public init(
            type: String,
            uri: String,
            cid: String,
            value: JSON,
            blobCids: [String],
            indexedAt: String,
            moderation: Bluesky.ToolsOzoneModerationDefsModeration,
            repo: Bluesky.ToolsOzoneModerationDefsRepoView
        ) {
            self.type = type
            self.uri = uri
            self.cid = cid
            self.value = value
            self.blobCids = blobCids
            self.indexedAt = indexedAt
            self.moderation = moderation
            self.repo = repo
        }
    }
}
