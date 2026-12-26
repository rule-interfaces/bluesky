public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedGallery: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyEmbedGallery.TypeValue
        public var items: [Bluesky.AppBskyEmbedGalleryImage]

        public init(items: [Bluesky.AppBskyEmbedGalleryImage]) {
            self.items = items
            self.type = .appBskyEmbedGallery
        }

        private init(type: Bluesky.AppBskyEmbedGallery.TypeValue, items: [Bluesky.AppBskyEmbedGalleryImage]) {
            self.type = type
            self.items = items
        }
    }
}

extension Bluesky.AppBskyEmbedGallery.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyEmbedGallery {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyEmbedGallery = "app.bsky.embed.gallery"
    }
}
