import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedVideoView: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var cid: String
        public var playlist: String
        public var thumbnail: String?
        public var alt: String?
        @Named("aspectRatio")
        public var aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio?
        public var presentation: Bluesky.AppBskyEmbedVideoView.Presentation?

        public init(
            type: String,
            cid: String,
            playlist: String,
            thumbnail: String? = nil,
            alt: String? = nil,
            aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio? = nil,
            presentation: Bluesky.AppBskyEmbedVideoView.Presentation? = nil
        ) {
            self.type = type
            self.cid = cid
            self.playlist = playlist
            self.thumbnail = thumbnail
            self.alt = alt
            self.aspectRatio = aspectRatio
            self.presentation = presentation
        }
    }
}

extension Bluesky.AppBskyEmbedVideoView {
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
