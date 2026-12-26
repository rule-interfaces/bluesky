public import Bluesky
public import Bluesky_Types_1
public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedExternalViewExternalSource: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var title: String
        public var icon: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var description: String?
        public var theme: Bluesky.AppBskyEmbedExternalViewExternalSourceTheme?

        public init(
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            title: String,
            icon: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            description: String? = nil,
            theme: Bluesky.AppBskyEmbedExternalViewExternalSourceTheme? = nil
        ) {
            self.uri = uri
            self.title = title
            self.icon = icon
            self.description = description
            self.theme = theme
        }
    }
}
