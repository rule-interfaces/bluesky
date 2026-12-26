public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedExternalViewExternalSourceTheme: Hashable, Sendable, JSON.Coded {
        @Named("backgroundRGB")
        public var backgroundRGB: Bluesky.AppBskyEmbedExternalColorRGB?
        @Named("foregroundRGB")
        public var foregroundRGB: Bluesky.AppBskyEmbedExternalColorRGB?
        @Named("accentRGB")
        public var accentRGB: Bluesky.AppBskyEmbedExternalColorRGB?
        @Named("accentForegroundRGB")
        public var accentForegroundRGB: Bluesky.AppBskyEmbedExternalColorRGB?

        public init(
            backgroundRGB: Bluesky.AppBskyEmbedExternalColorRGB? = nil,
            foregroundRGB: Bluesky.AppBskyEmbedExternalColorRGB? = nil,
            accentRGB: Bluesky.AppBskyEmbedExternalColorRGB? = nil,
            accentForegroundRGB: Bluesky.AppBskyEmbedExternalColorRGB? = nil
        ) {
            self.backgroundRGB = backgroundRGB
            self.foregroundRGB = foregroundRGB
            self.accentRGB = accentRGB
            self.accentForegroundRGB = accentForegroundRGB
        }
    }
}
