public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyAgeassuranceDefsStateMetadata: Hashable, Sendable, JSON.Coded {
        @Named("accountCreatedAt")
        public var accountCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(accountCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.accountCreatedAt = accountCreatedAt
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyContactDefsSyncStatus: Hashable, Sendable, JSON.Coded {
        @Named("syncedAt")
        public var syncedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("matchesCount")
        public var matchesCount: Int64

        public init(syncedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, matchesCount: Int64) {
            self.syncedAt = syncedAt
            self.matchesCount = matchesCount
        }
    }
}
