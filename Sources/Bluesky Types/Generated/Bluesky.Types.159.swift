public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedRecordWithMedia: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyEmbedRecordWithMedia.TypeValue
        public var record: Bluesky.AppBskyEmbedRecord
        public var media: Bluesky.AppBskyEmbedRecordWithMedia.Media

        public init(record: Bluesky.AppBskyEmbedRecord, media: Bluesky.AppBskyEmbedRecordWithMedia.Media) {
            self.record = record
            self.media = media
            self.type = .appBskyEmbedRecordWithMedia
        }

        private init(type: Bluesky.AppBskyEmbedRecordWithMedia.TypeValue, record: Bluesky.AppBskyEmbedRecord, media: Bluesky.AppBskyEmbedRecordWithMedia.Media) {
            self.type = type
            self.record = record
            self.media = media
        }
    }
}

extension Bluesky.AppBskyEmbedRecordWithMedia.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyEmbedRecordWithMedia.Media {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("app.bsky.embed.images") { return .appBskyEmbedImages(try Bluesky.AppBskyEmbedImages.coder.parse(json: json)) }
                if json.isObject && json["$type"] == .string("app.bsky.embed.video") { return .appBskyEmbedVideo(try Bluesky.AppBskyEmbedVideo.coder.parse(json: json)) }
                if json.isObject && json["$type"] == .string("app.bsky.embed.gallery") { return .appBskyEmbedGallery(try Bluesky.AppBskyEmbedGallery.coder.parse(json: json)) }
                if json.isObject && json["$type"] == .string("app.bsky.embed.external") { return .appBskyEmbedExternal(try Bluesky.AppBskyEmbedExternal.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appBskyEmbedImages(let value): try Bluesky.AppBskyEmbedImages.coder.json(value)
                case .appBskyEmbedVideo(let value): try Bluesky.AppBskyEmbedVideo.coder.json(value)
                case .appBskyEmbedGallery(let value): try Bluesky.AppBskyEmbedGallery.coder.json(value)
                case .appBskyEmbedExternal(let value): try Bluesky.AppBskyEmbedExternal.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Bluesky.AppBskyEmbedRecordWithMedia {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyEmbedRecordWithMedia = "app.bsky.embed.recordWithMedia"
    }
}

extension Bluesky.AppBskyEmbedRecordWithMedia {
    public enum Media: Hashable, Sendable, JSON.Coded {
        indirect case appBskyEmbedImages(Bluesky.AppBskyEmbedImages)
        indirect case appBskyEmbedVideo(Bluesky.AppBskyEmbedVideo)
        indirect case appBskyEmbedGallery(Bluesky.AppBskyEmbedGallery)
        indirect case appBskyEmbedExternal(Bluesky.AppBskyEmbedExternal)
        case other(JSON)
    }
}
