public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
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

extension Bluesky.AppBskyEmbedImagesImage.Image.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyEmbedImagesImage.Image {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blob
    }
}

extension Bluesky.AppBskyEmbedImagesImage.Image {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ref: Hashable, Sendable, JSON.Coded {
        @Named("$link")
        public var link: Coder::Coder.Text<Bluesky.ATProtocol.CID>

        public init(link: Coder::Coder.Text<Bluesky.ATProtocol.CID>) {
            self.link = link
        }
    }
}

extension Bluesky.AppBskyEmbedImagesImage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Image: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyEmbedImagesImage.Image.TypeValue
        public var ref: Bluesky.AppBskyEmbedImagesImage.Image.Ref
        @Named("mimeType")
        public var mimeType: String
        public var size: Int64

        public init(ref: Bluesky.AppBskyEmbedImagesImage.Image.Ref, mimeType: String, size: Int64) {
            self.ref = ref
            self.mimeType = mimeType
            self.size = size
            self.type = .blob
        }

        private init(type: Bluesky.AppBskyEmbedImagesImage.Image.TypeValue, ref: Bluesky.AppBskyEmbedImagesImage.Image.Ref, mimeType: String, size: Int64) {
            self.type = type
            self.ref = ref
            self.mimeType = mimeType
            self.size = size
        }
    }
}
