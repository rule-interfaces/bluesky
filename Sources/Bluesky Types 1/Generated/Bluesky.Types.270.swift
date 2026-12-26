public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedVideo: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyEmbedVideo.TypeValue
        public var video: Bluesky.Blob
        public var captions: [Bluesky.AppBskyEmbedVideoCaption]?
        public var alt: String?
        @Named("aspectRatio")
        public var aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio?
        public var presentation: Bluesky.AppBskyEmbedVideo.Presentation?

        public init(
            video: Bluesky.Blob,
            captions: [Bluesky.AppBskyEmbedVideoCaption]? = nil,
            alt: String? = nil,
            aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio? = nil,
            presentation: Bluesky.AppBskyEmbedVideo.Presentation? = nil
        ) {
            self.video = video
            self.captions = captions
            self.alt = alt
            self.aspectRatio = aspectRatio
            self.presentation = presentation
            self.type = .appBskyEmbedVideo
        }

        private init(
            type: Bluesky.AppBskyEmbedVideo.TypeValue,
            video: Bluesky.Blob,
            captions: [Bluesky.AppBskyEmbedVideoCaption]?,
            alt: String?,
            aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio?,
            presentation: Bluesky.AppBskyEmbedVideo.Presentation?
        ) {
            self.type = type
            self.video = video
            self.captions = captions
            self.alt = alt
            self.aspectRatio = aspectRatio
            self.presentation = presentation
        }
    }
}

extension Bluesky.AppBskyEmbedVideo.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyEmbedVideo.Presentation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "gif": .gif
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .gif: "gif"
        case .other(let value): value
        }
    }
}

extension Bluesky.AppBskyEmbedVideo {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyEmbedVideo = "app.bsky.embed.video"
    }
}

extension Bluesky.AppBskyEmbedVideo {
    public enum Presentation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case gif
        case other(String)
    }
}
