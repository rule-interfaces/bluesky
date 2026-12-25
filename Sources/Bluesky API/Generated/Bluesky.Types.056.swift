import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereActivityRecommendationsItem: Hashable, Sendable, JSON.Coded {
        public var uri: String
        @Named("feedContext")
        public var feedContext: String?

        public init(uri: String, feedContext: String? = nil) {
            self.uri = uri
            self.feedContext = feedContext
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereAppsAppCard: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var title: String?
        public var description: String?
        public var logo: String?
        public var banner: String?
        public var url: String?
        public var category: String?
        @Named("overlayColor")
        public var overlayColor: String?
        public var profile: Bluesky.AppBskyActorDefsProfileViewDetailed?

        public init(
            id: String? = nil,
            title: String? = nil,
            description: String? = nil,
            logo: String? = nil,
            banner: String? = nil,
            url: String? = nil,
            category: String? = nil,
            overlayColor: String? = nil,
            profile: Bluesky.AppBskyActorDefsProfileViewDetailed? = nil
        ) {
            self.id = id
            self.title = title
            self.description = description
            self.logo = logo
            self.banner = banner
            self.url = url
            self.category = category
            self.overlayColor = overlayColor
            self.profile = profile
        }
    }
}
