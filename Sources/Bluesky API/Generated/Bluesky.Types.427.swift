import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedGalleryImage: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var image: Bluesky.AppBskyEmbedGalleryImage.Image
        public var alt: String
        @Named("aspectRatio")
        public var aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio

        public init(type: String, image: Bluesky.AppBskyEmbedGalleryImage.Image, alt: String, aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio) {
            self.type = type
            self.image = image
            self.alt = alt
            self.aspectRatio = aspectRatio
        }
    }
}

extension Bluesky.AppBskyEmbedGalleryImage.Image {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ref: Hashable, Sendable, JSON.Coded {
        @Named("$link")
        public var link: String

        public init(link: String) {
            self.link = link
        }
    }
}

extension Bluesky.AppBskyEmbedGalleryImage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Image: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var ref: Bluesky.AppBskyEmbedGalleryImage.Image.Ref
        @Named("mimeType")
        public var mimeType: String
        public var size: Int64

        public init(type: String, ref: Bluesky.AppBskyEmbedGalleryImage.Image.Ref, mimeType: String, size: Int64) {
            self.type = type
            self.ref = ref
            self.mimeType = mimeType
            self.size = size
        }
    }
}
