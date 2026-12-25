import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereExploreTabAppCard: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var title: String?
        public var description: String?
        public var logo: String?
        @Named("backgroundImage")
        public var backgroundImage: String?
        @Named("overlayColor")
        public var overlayColor: String?
        @Named("textColor")
        public var textColor: String?
        public var url: String?
        public var category: String?
        public var profile: Bluesky.AppBskyActorDefsProfileViewDetailed?

        public init(
            id: String? = nil,
            title: String? = nil,
            description: String? = nil,
            logo: String? = nil,
            backgroundImage: String? = nil,
            overlayColor: String? = nil,
            textColor: String? = nil,
            url: String? = nil,
            category: String? = nil,
            profile: Bluesky.AppBskyActorDefsProfileViewDetailed? = nil
        ) {
            self.id = id
            self.title = title
            self.description = description
            self.logo = logo
            self.backgroundImage = backgroundImage
            self.overlayColor = overlayColor
            self.textColor = textColor
            self.url = url
            self.category = category
            self.profile = profile
        }
    }
}
