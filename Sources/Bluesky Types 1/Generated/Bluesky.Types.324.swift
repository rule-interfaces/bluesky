public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedExternalViewExternalSourceTheme: Hashable, Sendable, JSON.Coded {
        @Named("backgroundRGB")
        public var backgroundRgb: Bluesky.AppBskyEmbedExternalColorRGB?
        @Named("foregroundRGB")
        public var foregroundRgb: Bluesky.AppBskyEmbedExternalColorRGB?
        @Named("accentRGB")
        public var accentRgb: Bluesky.AppBskyEmbedExternalColorRGB?
        @Named("accentForegroundRGB")
        public var accentForegroundRgb: Bluesky.AppBskyEmbedExternalColorRGB?

        public init(
            backgroundRgb: Bluesky.AppBskyEmbedExternalColorRGB? = nil,
            foregroundRgb: Bluesky.AppBskyEmbedExternalColorRGB? = nil,
            accentRgb: Bluesky.AppBskyEmbedExternalColorRGB? = nil,
            accentForegroundRgb: Bluesky.AppBskyEmbedExternalColorRGB? = nil
        ) {
            self.backgroundRgb = backgroundRgb
            self.foregroundRgb = foregroundRgb
            self.accentRgb = accentRgb
            self.accentForegroundRgb = accentForegroundRgb
        }
    }
}
