import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyDraftDefsDraftView: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var draft: Bluesky.AppBskyDraftDefsDraft
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String

        public init(id: String, draft: Bluesky.AppBskyDraftDefsDraft, createdAt: String, updatedAt: String) {
            self.id = id
            self.draft = draft
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyDraftDefsDraftWithId: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var draft: Bluesky.AppBskyDraftDefsDraft

        public init(id: String, draft: Bluesky.AppBskyDraftDefsDraft) {
            self.id = id
            self.draft = draft
        }
    }
}
