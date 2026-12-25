import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedGalleryViewImage: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var thumbnail: String
        public var fullsize: String
        public var alt: String
        @Named("aspectRatio")
        public var aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio

        public init(type: String, thumbnail: String, fullsize: String, alt: String, aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio) {
            self.type = type
            self.thumbnail = thumbnail
            self.fullsize = fullsize
            self.alt = alt
            self.aspectRatio = aspectRatio
        }
    }
}
