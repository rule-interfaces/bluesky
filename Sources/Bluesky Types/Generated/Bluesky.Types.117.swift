public import Bluesky
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_5646
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_5646
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedPost: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyFeedPost.TypeValue
        public var text: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var entities: [Bluesky.AppBskyFeedPostEntity]?
        public var facets: [Bluesky.AppBskyRichtextFacet]?
        public var reply: Bluesky.AppBskyFeedPostReplyRef?
        public var embed: Bluesky.AppBskyFeedPost.Embed?
        public var langs: [Coder::Coder.Text<IETF.RFC.`5646`.Tag>]?
        public var labels: Bluesky.ComAtprotoLabelDefsSelfLabels?
        public var tags: [String]?
        public var topic: Bluesky.AppBskyFeedPostTopic?

        public init(
            text: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            entities: [Bluesky.AppBskyFeedPostEntity]? = nil,
            facets: [Bluesky.AppBskyRichtextFacet]? = nil,
            reply: Bluesky.AppBskyFeedPostReplyRef? = nil,
            embed: Bluesky.AppBskyFeedPost.Embed? = nil,
            langs: [Coder::Coder.Text<IETF.RFC.`5646`.Tag>]? = nil,
            labels: Bluesky.ComAtprotoLabelDefsSelfLabels? = nil,
            tags: [String]? = nil,
            topic: Bluesky.AppBskyFeedPostTopic? = nil
        ) {
            self.text = text
            self.createdAt = createdAt
            self.entities = entities
            self.facets = facets
            self.reply = reply
            self.embed = embed
            self.langs = langs
            self.labels = labels
            self.tags = tags
            self.topic = topic
            self.type = .appBskyFeedPost
        }

        private init(
            type: Bluesky.AppBskyFeedPost.TypeValue,
            text: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            entities: [Bluesky.AppBskyFeedPostEntity]?,
            facets: [Bluesky.AppBskyRichtextFacet]?,
            reply: Bluesky.AppBskyFeedPostReplyRef?,
            embed: Bluesky.AppBskyFeedPost.Embed?,
            langs: [Coder::Coder.Text<IETF.RFC.`5646`.Tag>]?,
            labels: Bluesky.ComAtprotoLabelDefsSelfLabels?,
            tags: [String]?,
            topic: Bluesky.AppBskyFeedPostTopic?
        ) {
            self.type = type
            self.text = text
            self.createdAt = createdAt
            self.entities = entities
            self.facets = facets
            self.reply = reply
            self.embed = embed
            self.langs = langs
            self.labels = labels
            self.tags = tags
            self.topic = topic
        }
    }
}

extension Bluesky.AppBskyFeedPost.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyFeedPost.Embed {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("app.bsky.embed.recordWithMedia") { return .appBskyEmbedRecordWithMedia(try Bluesky.AppBskyEmbedRecordWithMedia.coder.parse(json: json)) }
                if json.isObject && json["$type"] == .string("app.bsky.embed.images") { return .appBskyEmbedImages(try Bluesky.AppBskyEmbedImages.coder.parse(json: json)) }
                if json.isObject && json["$type"] == .string("app.bsky.embed.video") { return .appBskyEmbedVideo(try Bluesky.AppBskyEmbedVideo.coder.parse(json: json)) }
                if json.isObject && json["$type"] == .string("app.bsky.embed.gallery") { return .appBskyEmbedGallery(try Bluesky.AppBskyEmbedGallery.coder.parse(json: json)) }
                if json.isObject && json["$type"] == .string("app.bsky.embed.external") { return .appBskyEmbedExternal(try Bluesky.AppBskyEmbedExternal.coder.parse(json: json)) }
                if json.isObject && json["$type"] == .string("app.bsky.embed.record") { return .appBskyEmbedRecordMember(try Bluesky.AppBskyEmbedRecordMember.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appBskyEmbedImages(let value): try Bluesky.AppBskyEmbedImages.coder.json(value)
                case .appBskyEmbedVideo(let value): try Bluesky.AppBskyEmbedVideo.coder.json(value)
                case .appBskyEmbedGallery(let value): try Bluesky.AppBskyEmbedGallery.coder.json(value)
                case .appBskyEmbedExternal(let value): try Bluesky.AppBskyEmbedExternal.coder.json(value)
                case .appBskyEmbedRecordMember(let value): try Bluesky.AppBskyEmbedRecordMember.coder.json(value)
                case .appBskyEmbedRecordWithMedia(let value): try Bluesky.AppBskyEmbedRecordWithMedia.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Bluesky.AppBskyFeedPost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyFeedPost = "app.bsky.feed.post"
    }
}

extension Bluesky.AppBskyFeedPost {
    public enum Embed: Hashable, Sendable, JSON.Coded {
        indirect case appBskyEmbedImages(Bluesky.AppBskyEmbedImages)
        indirect case appBskyEmbedVideo(Bluesky.AppBskyEmbedVideo)
        indirect case appBskyEmbedGallery(Bluesky.AppBskyEmbedGallery)
        indirect case appBskyEmbedExternal(Bluesky.AppBskyEmbedExternal)
        indirect case appBskyEmbedRecordMember(Bluesky.AppBskyEmbedRecordMember)
        indirect case appBskyEmbedRecordWithMedia(Bluesky.AppBskyEmbedRecordWithMedia)
        case other(JSON)
    }
}
