import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedImagesImage: Hashable, Sendable, JSON.Coded {
        public var image: Bluesky.AppBskyEmbedImagesImage.Image
        public var alt: String
        @Named("aspectRatio")
        public var aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio?

        public init(image: Bluesky.AppBskyEmbedImagesImage.Image, alt: String, aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio? = nil) {
            self.image = image
            self.alt = alt
            self.aspectRatio = aspectRatio
        }
    }
}

extension Bluesky.AppBskyEmbedImagesImage.Image {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ref: Hashable, Sendable, JSON.Coded {
        @Named("$link")
        public var link: String

        public init(link: String) {
            self.link = link
        }
    }
}

extension Bluesky.AppBskyEmbedImagesImage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Image: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var ref: Bluesky.AppBskyEmbedImagesImage.Image.Ref
        @Named("mimeType")
        public var mimeType: String
        public var size: Int64

        public init(type: String, ref: Bluesky.AppBskyEmbedImagesImage.Image.Ref, mimeType: String, size: Int64) {
            self.type = type
            self.ref = ref
            self.mimeType = mimeType
            self.size = size
        }
    }
}
