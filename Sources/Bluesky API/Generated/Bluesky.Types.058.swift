import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereExploreTabAnnouncementBanner: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var title: String?
        public var description: String?
        public var url: String?
        public var image: String?
        @Named("overlayColor")
        public var overlayColor: String?
        @Named("textColor")
        public var textColor: String?

        public init(id: String? = nil, title: String? = nil, description: String? = nil, url: String? = nil, image: String? = nil, overlayColor: String? = nil, textColor: String? = nil) {
            self.id = id
            self.title = title
            self.description = description
            self.url = url
            self.image = image
            self.overlayColor = overlayColor
            self.textColor = textColor
        }
    }
}
