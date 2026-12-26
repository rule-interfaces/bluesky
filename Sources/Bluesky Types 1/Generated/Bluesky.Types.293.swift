public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedImagesViewImage: Hashable, Sendable, JSON.Coded {
        public var thumb: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var fullsize: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var alt: String
        @Named("aspectRatio")
        public var aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio?

        public init(thumb: Coder::Coder.Text<IETF.RFC.`3986`.URI>, fullsize: Coder::Coder.Text<IETF.RFC.`3986`.URI>, alt: String, aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio? = nil) {
            self.thumb = thumb
            self.fullsize = fullsize
            self.alt = alt
            self.aspectRatio = aspectRatio
        }
    }
}
