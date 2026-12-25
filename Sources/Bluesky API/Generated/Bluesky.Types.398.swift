import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedRecordViewNotFound: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var uri: String
        @Named("notFound")
        public var notFound: Bool

        public init(type: String, uri: String, notFound: Bool) {
            self.type = type
            self.uri = uri
            self.notFound = notFound
        }
    }
}
