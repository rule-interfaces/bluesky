public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedImagesView: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyEmbedImagesView.TypeValue
        public var images: [Bluesky.AppBskyEmbedImagesViewImage]

        public init(images: [Bluesky.AppBskyEmbedImagesViewImage]) {
            self.images = images
            self.type = .appBskyEmbedImagesView
        }

        private init(type: Bluesky.AppBskyEmbedImagesView.TypeValue, images: [Bluesky.AppBskyEmbedImagesViewImage]) {
            self.type = type
            self.images = images
        }
    }
}

extension Bluesky.AppBskyEmbedImagesView.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyEmbedImagesView {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyEmbedImagesView = "app.bsky.embed.images#view"
    }
}
