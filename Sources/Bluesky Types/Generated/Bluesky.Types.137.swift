public import Bluesky
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereExploreTabPublicationItem: Hashable, Sendable, JSON.Coded {
        public var featured: Bool
        public var view: Bluesky.AppBskyEmbedExternalViewArticlePublication

        public init(featured: Bool, view: Bluesky.AppBskyEmbedExternalViewArticlePublication) {
            self.featured = featured
            self.view = view
        }
    }
}
