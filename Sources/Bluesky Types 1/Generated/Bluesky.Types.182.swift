public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedExternalViewGalleryImage: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyEmbedExternalViewGalleryImage.TypeValue
        public var thumbnail: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var fullsize: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var alt: String?
        @Named("aspectRatio")
        public var aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio?

        public init(thumbnail: Coder::Coder.Text<IETF.RFC.`3986`.URI>, fullsize: Coder::Coder.Text<IETF.RFC.`3986`.URI>, alt: String? = nil, aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio? = nil) {
            self.thumbnail = thumbnail
            self.fullsize = fullsize
            self.alt = alt
            self.aspectRatio = aspectRatio
            self.type = .appBskyEmbedExternalViewGalleryImage
        }

        private init(
            type: Bluesky.AppBskyEmbedExternalViewGalleryImage.TypeValue,
            thumbnail: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            fullsize: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            alt: String?,
            aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio?
        ) {
            self.type = type
            self.thumbnail = thumbnail
            self.fullsize = fullsize
            self.alt = alt
            self.aspectRatio = aspectRatio
        }
    }
}

extension Bluesky.AppBskyEmbedExternalViewGalleryImage.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyEmbedExternalViewGalleryImage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyEmbedExternalViewGalleryImage = "app.bsky.embed.external#viewGalleryImage"
    }
}
