public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedRecordWithMediaView: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyEmbedRecordWithMediaView.TypeValue
        public var record: Bluesky.AppBskyEmbedRecordView
        public var media: Bluesky.AppBskyEmbedRecordWithMediaView.Media

        public init(record: Bluesky.AppBskyEmbedRecordView, media: Bluesky.AppBskyEmbedRecordWithMediaView.Media) {
            self.record = record
            self.media = media
            self.type = .appBskyEmbedRecordWithMediaView
        }

        private init(type: Bluesky.AppBskyEmbedRecordWithMediaView.TypeValue, record: Bluesky.AppBskyEmbedRecordView, media: Bluesky.AppBskyEmbedRecordWithMediaView.Media) {
            self.type = type
            self.record = record
            self.media = media
        }
    }
}

extension Bluesky.AppBskyEmbedRecordWithMediaView.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyEmbedRecordWithMediaView.Media {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("app.bsky.embed.video#view") { return .appBskyEmbedVideoView(try Bluesky.AppBskyEmbedVideoView.coder.parse(json: json)) }
                if json.isObject && json["$type"] == .string("app.bsky.embed.images#view") { return .appBskyEmbedImagesView(try Bluesky.AppBskyEmbedImagesView.coder.parse(json: json)) }
                if json.isObject && json["$type"] == .string("app.bsky.embed.gallery#view") { return .appBskyEmbedGalleryView(try Bluesky.AppBskyEmbedGalleryView.coder.parse(json: json)) }
                if json.isObject && json["$type"] == .string("app.bsky.embed.external#view") {
                    return .appBskyEmbedExternalViewMember(try Bluesky.AppBskyEmbedExternalViewMember.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appBskyEmbedImagesView(let value): try Bluesky.AppBskyEmbedImagesView.coder.json(value)
                case .appBskyEmbedVideoView(let value): try Bluesky.AppBskyEmbedVideoView.coder.json(value)
                case .appBskyEmbedGalleryView(let value): try Bluesky.AppBskyEmbedGalleryView.coder.json(value)
                case .appBskyEmbedExternalViewMember(let value): try Bluesky.AppBskyEmbedExternalViewMember.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Bluesky.AppBskyEmbedRecordWithMediaView {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyEmbedRecordWithMediaView = "app.bsky.embed.recordWithMedia#view"
    }
}

extension Bluesky.AppBskyEmbedRecordWithMediaView {
    public enum Media: Hashable, Sendable, JSON.Coded {
        indirect case appBskyEmbedImagesView(Bluesky.AppBskyEmbedImagesView)
        indirect case appBskyEmbedVideoView(Bluesky.AppBskyEmbedVideoView)
        indirect case appBskyEmbedGalleryView(Bluesky.AppBskyEmbedGalleryView)
        indirect case appBskyEmbedExternalViewMember(Bluesky.AppBskyEmbedExternalViewMember)
        case other(JSON)
    }
}
