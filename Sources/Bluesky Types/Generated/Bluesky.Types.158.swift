public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedExternal: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyEmbedExternal.TypeValue
        public var external: Bluesky.AppBskyEmbedExternalExternal

        public init(external: Bluesky.AppBskyEmbedExternalExternal) {
            self.external = external
            self.type = .appBskyEmbedExternal
        }

        private init(type: Bluesky.AppBskyEmbedExternal.TypeValue, external: Bluesky.AppBskyEmbedExternalExternal) {
            self.type = type
            self.external = external
        }
    }
}

extension Bluesky.AppBskyEmbedExternal.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyEmbedExternal {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyEmbedExternal = "app.bsky.embed.external"
    }
}
