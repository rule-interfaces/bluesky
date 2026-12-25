import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedImagesViewImage: Hashable, Sendable, JSON.Coded {
        public var thumb: String
        public var fullsize: String
        public var alt: String
        @Named("aspectRatio")
        public var aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio?

        public init(thumb: String, fullsize: String, alt: String, aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio? = nil) {
            self.thumb = thumb
            self.fullsize = fullsize
            self.alt = alt
            self.aspectRatio = aspectRatio
        }
    }
}
