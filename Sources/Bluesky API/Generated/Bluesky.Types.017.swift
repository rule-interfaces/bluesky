import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyContactDefsSyncStatus: Hashable, Sendable, JSON.Coded {
        @Named("syncedAt")
        public var syncedAt: String
        @Named("matchesCount")
        public var matchesCount: Int64

        public init(syncedAt: String, matchesCount: Int64) {
            self.syncedAt = syncedAt
            self.matchesCount = matchesCount
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyContactDefsMatchAndContactIndex: Hashable, Sendable, JSON.Coded {
        public var match: Bluesky.AppBskyActorDefsProfileView
        @Named("contactIndex")
        public var contactIndex: Int64

        public init(match: Bluesky.AppBskyActorDefsProfileView, contactIndex: Int64) {
            self.match = match
            self.contactIndex = contactIndex
        }
    }
}
