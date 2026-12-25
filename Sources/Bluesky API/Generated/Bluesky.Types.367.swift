import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedGallery: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var items: [Bluesky.AppBskyEmbedGalleryImage]

        public init(type: String, items: [Bluesky.AppBskyEmbedGalleryImage]) {
            self.type = type
            self.items = items
        }
    }
}
