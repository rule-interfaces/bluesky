public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedGalleryView: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyEmbedGalleryView.TypeValue
        public var items: [Bluesky.AppBskyEmbedGalleryViewImage]

        public init(items: [Bluesky.AppBskyEmbedGalleryViewImage]) {
            self.items = items
            self.type = .appBskyEmbedGalleryView
        }

        private init(type: Bluesky.AppBskyEmbedGalleryView.TypeValue, items: [Bluesky.AppBskyEmbedGalleryViewImage]) {
            self.type = type
            self.items = items
        }
    }
}

extension Bluesky.AppBskyEmbedGalleryView.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyEmbedGalleryView {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyEmbedGalleryView = "app.bsky.embed.gallery#view"
    }
}
