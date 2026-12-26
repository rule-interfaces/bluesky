public import Bluesky
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyDraftDefsDraftEmbedRecord: Hashable, Sendable, JSON.Coded {
        public var record: Bluesky.ComAtprotoRepoStrongRef

        public init(record: Bluesky.ComAtprotoRepoStrongRef) {
            self.record = record
        }
    }
}
