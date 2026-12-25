public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedExternalViewExternalSource: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var title: String
        public var icon: String?
        public var description: String?
        public var theme: Bluesky.AppBskyEmbedExternalViewExternalSourceTheme?

        public init(uri: String, title: String, icon: String? = nil, description: String? = nil, theme: Bluesky.AppBskyEmbedExternalViewExternalSourceTheme? = nil) {
            self.uri = uri
            self.title = title
            self.icon = icon
            self.description = description
            self.theme = theme
        }
    }
}
