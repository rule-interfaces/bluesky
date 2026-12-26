public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedImages: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyEmbedImages.TypeValue
        public var images: [Bluesky.AppBskyEmbedImagesImage]

        public init(images: [Bluesky.AppBskyEmbedImagesImage]) {
            self.images = images
            self.type = .appBskyEmbedImages
        }

        private init(type: Bluesky.AppBskyEmbedImages.TypeValue, images: [Bluesky.AppBskyEmbedImagesImage]) {
            self.type = type
            self.images = images
        }
    }
}

extension Bluesky.AppBskyEmbedImages.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyEmbedImages {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyEmbedImages = "app.bsky.embed.images"
    }
}
