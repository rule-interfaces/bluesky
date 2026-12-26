public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyRichtextFacetTag: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyRichtextFacetTag.TypeValue
        public var tag: String

        public init(tag: String) {
            self.tag = tag
            self.type = .appBskyRichtextFacetTag
        }

        private init(type: Bluesky.AppBskyRichtextFacetTag.TypeValue, tag: String) {
            self.type = type
            self.tag = tag
        }
    }
}

extension Bluesky.AppBskyRichtextFacetTag.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyRichtextFacetTag {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyRichtextFacetTag = "app.bsky.richtext.facet#tag"
    }
}
