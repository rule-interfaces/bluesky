import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedVideo: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var video: Bluesky.Blob
        public var captions: [Bluesky.AppBskyEmbedVideoCaption]?
        public var alt: String?
        @Named("aspectRatio")
        public var aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio?
        public var presentation: Bluesky.AppBskyEmbedVideo.Presentation?

        public init(
            type: String,
            video: Bluesky.Blob,
            captions: [Bluesky.AppBskyEmbedVideoCaption]? = nil,
            alt: String? = nil,
            aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio? = nil,
            presentation: Bluesky.AppBskyEmbedVideo.Presentation? = nil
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

extension Bluesky.AppBskyEmbedVideo {
    public enum Presentation: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case `default`
        case gif
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "default": .`default`
                case "gif": .gif
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .`default`: "default"
            case .gif: "gif"
            case .other(let value): value
            }
        }
    }
}
