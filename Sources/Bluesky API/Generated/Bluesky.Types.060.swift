import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereExploreTabGalleryList: Hashable, Sendable, JSON.Coded {
        public var items: [Bluesky.AppBskyUnspeccedGetAtmosphereExploreTabGalleryItem]
        @Named("recIdStr")
        public var recIdStr: String?

        public init(items: [Bluesky.AppBskyUnspeccedGetAtmosphereExploreTabGalleryItem], recIdStr: String? = nil) {
            self.items = items
            self.recIdStr = recIdStr
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereExploreTabLivestreamList: Hashable, Sendable, JSON.Coded {
        public var items: [Bluesky.AppBskyUnspeccedGetAtmosphereExploreTabLivestreamItem]
        @Named("recIdStr")
        public var recIdStr: String?

        public init(items: [Bluesky.AppBskyUnspeccedGetAtmosphereExploreTabLivestreamItem], recIdStr: String? = nil) {
            self.items = items
            self.recIdStr = recIdStr
        }
    }
}
