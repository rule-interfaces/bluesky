public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedExternalViewArticlePublicationTheme: Hashable, Sendable, JSON.Coded {
        public var background: String?
        public var foreground: String?
        public var accent: String?
        @Named("accentForeground")
        public var accentForeground: String?

        public init(background: String? = nil, foreground: String? = nil, accent: String? = nil, accentForeground: String? = nil) {
            self.background = background
            self.foreground = foreground
            self.accent = accent
            self.accentForeground = accentForeground
        }
    }
}
