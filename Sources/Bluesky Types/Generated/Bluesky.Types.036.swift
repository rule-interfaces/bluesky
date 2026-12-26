public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereAppsAppCard: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var title: String?
        public var description: String?
        public var logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var banner: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var category: String?
        @Named("overlayColor")
        public var overlayColor: String?
        public var profile: Bluesky.AppBskyActorDefsProfileViewDetailed?

        public init(
            id: String? = nil,
            title: String? = nil,
            description: String? = nil,
            logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            banner: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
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
