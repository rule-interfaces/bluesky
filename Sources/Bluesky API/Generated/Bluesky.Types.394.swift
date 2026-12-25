import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyRichtextFacetTag: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var tag: String

        public init(type: String, tag: String) {
            self.type = type
            self.tag = tag
        }
    }
}
