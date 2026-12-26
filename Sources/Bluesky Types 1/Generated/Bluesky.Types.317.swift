public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedGalleryImage: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyEmbedGalleryImage.TypeValue
        public var image: Bluesky.AppBskyEmbedGalleryImage.Image
        public var alt: String
        @Named("aspectRatio")
        public var aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio

        public init(image: Bluesky.AppBskyEmbedGalleryImage.Image, alt: String, aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio) {
            self.image = image
            self.alt = alt
            self.aspectRatio = aspectRatio
            self.type = .appBskyEmbedGalleryImage
        }

        private init(type: Bluesky.AppBskyEmbedGalleryImage.TypeValue, image: Bluesky.AppBskyEmbedGalleryImage.Image, alt: String, aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio) {
            self.type = type
            self.image = image
            self.alt = alt
            self.aspectRatio = aspectRatio
        }
    }
}

extension Bluesky.AppBskyEmbedGalleryImage.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyEmbedGalleryImage.Image.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyEmbedGalleryImage.Image {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blob
    }
}

extension Bluesky.AppBskyEmbedGalleryImage.Image {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ref: Hashable, Sendable, JSON.Coded {
        @Named("$link")
        public var link: Coder::Coder.Text<Bluesky.ATProtocol.CID>

        public init(link: Coder::Coder.Text<Bluesky.ATProtocol.CID>) {
            self.link = link
        }
    }
}

extension Bluesky.AppBskyEmbedGalleryImage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyEmbedGalleryImage = "app.bsky.embed.gallery#image"
    }
}

extension Bluesky.AppBskyEmbedGalleryImage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Image: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyEmbedGalleryImage.Image.TypeValue
        public var ref: Bluesky.AppBskyEmbedGalleryImage.Image.Ref
        @Named("mimeType")
        public var mimeType: String
        public var size: Int64

        public init(ref: Bluesky.AppBskyEmbedGalleryImage.Image.Ref, mimeType: String, size: Int64) {
            self.ref = ref
            self.mimeType = mimeType
            self.size = size
            self.type = .blob
        }

        private init(type: Bluesky.AppBskyEmbedGalleryImage.Image.TypeValue, ref: Bluesky.AppBskyEmbedGalleryImage.Image.Ref, mimeType: String, size: Int64) {
            self.type = type
            self.ref = ref
            self.mimeType = mimeType
            self.size = size
        }
    }
}
