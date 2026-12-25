import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedGalleryView: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var items: [Bluesky.AppBskyEmbedGalleryViewImage]

        public init(type: String, items: [Bluesky.AppBskyEmbedGalleryViewImage]) {
            self.type = type
            self.items = items
        }
    }
}
