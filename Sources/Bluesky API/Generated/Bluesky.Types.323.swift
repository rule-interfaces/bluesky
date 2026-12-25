import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedRecordMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var record: Bluesky.ComAtprotoRepoStrongRef

        public init(type: String, record: Bluesky.ComAtprotoRepoStrongRef) {
            self.type = type
            self.record = record
        }
    }
}
