public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyDraftDefsDraftEmbedCaption: Hashable, Sendable, JSON.Coded {
        public var lang: String
        public var content: String

        public init(lang: String, content: String) {
            self.lang = lang
            self.content = content
        }
    }
}
