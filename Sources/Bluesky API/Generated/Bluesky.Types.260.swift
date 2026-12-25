import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedImagesView: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var images: [Bluesky.AppBskyEmbedImagesViewImage]

        public init(type: String, images: [Bluesky.AppBskyEmbedImagesViewImage]) {
            self.type = type
            self.images = images
        }
    }
}
