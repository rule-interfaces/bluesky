public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedRecordMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyEmbedRecordMember.TypeValue
        public var record: Bluesky.ComAtprotoRepoStrongRef

        public init(record: Bluesky.ComAtprotoRepoStrongRef) {
            self.record = record
            self.type = .appBskyEmbedRecord
        }

        private init(type: Bluesky.AppBskyEmbedRecordMember.TypeValue, record: Bluesky.ComAtprotoRepoStrongRef) {
            self.type = type
            self.record = record
        }
    }
}

extension Bluesky.AppBskyEmbedRecordMember.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyEmbedRecordMember {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyEmbedRecord = "app.bsky.embed.record"
    }
}
