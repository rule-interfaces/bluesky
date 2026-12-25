import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereExploreArticleRecommendationsArticle: Hashable, Sendable, JSON.Coded {
        public var uri: String

        public init(uri: String) {
            self.uri = uri
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereExploreGalleryRecommendationsGallery: Hashable, Sendable, JSON.Coded {
        public var uri: String

        public init(uri: String) {
            self.uri = uri
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereExplorePublicationRecommendationsPublication: Hashable, Sendable, JSON.Coded {
        public var uri: String
        @Named("feedContext")
        public var feedContext: String?

        public init(uri: String, feedContext: String? = nil) {
            self.uri = uri
            self.feedContext = feedContext
        }
    }
}
