import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedRecordViewDetached: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var uri: String
        public var detached: Bool

        public init(type: String, uri: String, detached: Bool) {
            self.type = type
            self.uri = uri
            self.detached = detached
        }
    }
}
