import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedExternal: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var external: Bluesky.AppBskyEmbedExternalExternal

        public init(type: String, external: Bluesky.AppBskyEmbedExternalExternal) {
            self.type = type
            self.external = external
        }
    }
}
