import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedPost: Hashable, Sendable, JSON.Coded {
        public var text: String
        @Named("createdAt")
        public var createdAt: String
        public var entities: [Bluesky.AppBskyFeedPostEntity]?
        public var facets: [Bluesky.AppBskyRichtextFacet]?
        public var reply: Bluesky.AppBskyFeedPostReplyRef?
        public var embed: Bluesky.AppBskyFeedPost.Embed?
        public var langs: [String]?
        public var labels: Bluesky.ComAtprotoLabelDefsSelfLabels?
        public var tags: [String]?
        public var topic: Bluesky.AppBskyFeedPostTopic?

        public init(
            text: String,
            createdAt: String,
            entities: [Bluesky.AppBskyFeedPostEntity]? = nil,
            facets: [Bluesky.AppBskyRichtextFacet]? = nil,
            reply: Bluesky.AppBskyFeedPostReplyRef? = nil,
            embed: Bluesky.AppBskyFeedPost.Embed? = nil,
            langs: [String]? = nil,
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
        }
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
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("app.bsky.embed.recordWithMedia") {
                        return .appBskyEmbedRecordWithMedia(try Bluesky.AppBskyEmbedRecordWithMedia.coder.parse(json: json))
                    }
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
}
