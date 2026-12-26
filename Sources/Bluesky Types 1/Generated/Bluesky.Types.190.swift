public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedVideoView: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyEmbedVideoView.TypeValue
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        public var playlist: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var thumbnail: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var alt: String?
        @Named("aspectRatio")
        public var aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio?
        public var presentation: Bluesky.AppBskyEmbedVideoView.Presentation?

        public init(
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            playlist: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            thumbnail: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            alt: String? = nil,
            aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio? = nil,
            presentation: Bluesky.AppBskyEmbedVideoView.Presentation? = nil
        ) {
            self.cid = cid
            self.playlist = playlist
            self.thumbnail = thumbnail
            self.alt = alt
            self.aspectRatio = aspectRatio
            self.presentation = presentation
            self.type = .appBskyEmbedVideoView
        }

        private init(
            type: Bluesky.AppBskyEmbedVideoView.TypeValue,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            playlist: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            thumbnail: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            alt: String?,
            aspectRatio: Bluesky.AppBskyEmbedDefsAspectRatio?,
            presentation: Bluesky.AppBskyEmbedVideoView.Presentation?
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

extension Bluesky.AppBskyEmbedVideoView.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyEmbedVideoView.Presentation {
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

extension Bluesky.AppBskyEmbedVideoView {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyEmbedVideoView = "app.bsky.embed.video#view"
    }
}

extension Bluesky.AppBskyEmbedVideoView {
    public enum Presentation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case gif
        case other(String)
    }
}
