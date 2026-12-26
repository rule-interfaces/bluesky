public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereExploreTabAnnouncementBanner: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var title: String?
        public var description: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var image: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("overlayColor")
        public var overlayColor: String?
        @Named("textColor")
        public var textColor: String?

        public init(
            id: String? = nil,
            title: String? = nil,
            description: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            image: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            overlayColor: String? = nil,
            textColor: String? = nil
        ) {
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
