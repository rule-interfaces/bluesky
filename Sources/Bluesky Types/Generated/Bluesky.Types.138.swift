public import Bluesky
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereExploreTabGalleryItem: Hashable, Sendable, JSON.Coded {
        public var featured: Bool
        public var view: Bluesky.AppBskyEmbedExternalViewGallery

        public init(featured: Bool, view: Bluesky.AppBskyEmbedExternalViewGallery) {
            self.featured = featured
            self.view = view
        }
    }
}
