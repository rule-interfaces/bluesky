public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyRichtextFacetLink: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyRichtextFacetLink.TypeValue
        public var uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.uri = uri
            self.type = .appBskyRichtextFacetLink
        }

        private init(type: Bluesky.AppBskyRichtextFacetLink.TypeValue, uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.type = type
            self.uri = uri
        }
    }
}

extension Bluesky.AppBskyRichtextFacetLink.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyRichtextFacetLink {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyRichtextFacetLink = "app.bsky.richtext.facet#link"
    }
}
