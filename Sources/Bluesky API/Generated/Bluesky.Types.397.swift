import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedRecordViewRecord: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var uri: String
        public var cid: String
        public var author: Bluesky.AppBskyActorDefsProfileViewBasic
        public var value: JSON
        @Named("indexedAt")
        public var indexedAt: String
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        @Named("replyCount")
        public var replyCount: Int64?
        @Named("repostCount")
        public var repostCount: Int64?
        @Named("likeCount")
        public var likeCount: Int64?
        @Named("quoteCount")
        public var quoteCount: Int64?
        @Named("opThreadPostIndex")
        public var opThreadPostIndex: Int64?
        @Named("opThreadPostCount")
        public var opThreadPostCount: Int64?
        public var embeds: [Bluesky.AppBskyEmbedRecordViewRecord.Embeds]?
        @Named("editedAt")
        public var editedAt: String?

        public init(
            type: String,
            uri: String,
            cid: String,
            author: Bluesky.AppBskyActorDefsProfileViewBasic,
            value: JSON,
            indexedAt: String,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            replyCount: Int64? = nil,
            repostCount: Int64? = nil,
            likeCount: Int64? = nil,
            quoteCount: Int64? = nil,
            opThreadPostIndex: Int64? = nil,
            opThreadPostCount: Int64? = nil,
            embeds: [Bluesky.AppBskyEmbedRecordViewRecord.Embeds]? = nil,
            editedAt: String? = nil
        ) {
            self.type = type
            self.uri = uri
            self.cid = cid
            self.author = author
            self.value = value
            self.indexedAt = indexedAt
            self.labels = labels
            self.replyCount = replyCount
            self.repostCount = repostCount
            self.likeCount = likeCount
            self.quoteCount = quoteCount
            self.opThreadPostIndex = opThreadPostIndex
            self.opThreadPostCount = opThreadPostCount
            self.embeds = embeds
            self.editedAt = editedAt
        }
    }
}

extension Bluesky.AppBskyEmbedRecordViewRecord {
    public enum Embeds: Hashable, Sendable, JSON.Coded {
        indirect case appBskyEmbedImagesView(Bluesky.AppBskyEmbedImagesView)
        indirect case appBskyEmbedVideoView(Bluesky.AppBskyEmbedVideoView)
        indirect case appBskyEmbedGalleryView(Bluesky.AppBskyEmbedGalleryView)
        indirect case appBskyEmbedExternalViewMember(Bluesky.AppBskyEmbedExternalViewMember)
        indirect case appBskyEmbedRecordViewMember(Bluesky.AppBskyEmbedRecordViewMember)
        indirect case appBskyEmbedRecordWithMediaView(Bluesky.AppBskyEmbedRecordWithMediaView)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("app.bsky.embed.video#view") { return .appBskyEmbedVideoView(try Bluesky.AppBskyEmbedVideoView.coder.parse(json: json)) }
                    if json.isObject && json["$type"] == .string("app.bsky.embed.recordWithMedia#view") {
                        return .appBskyEmbedRecordWithMediaView(try Bluesky.AppBskyEmbedRecordWithMediaView.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.embed.images#view") { return .appBskyEmbedImagesView(try Bluesky.AppBskyEmbedImagesView.coder.parse(json: json)) }
                    if json.isObject && json["$type"] == .string("app.bsky.embed.gallery#view") { return .appBskyEmbedGalleryView(try Bluesky.AppBskyEmbedGalleryView.coder.parse(json: json)) }
                    if json.isObject && json["$type"] == .string("app.bsky.embed.external#view") {
                        return .appBskyEmbedExternalViewMember(try Bluesky.AppBskyEmbedExternalViewMember.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.embed.record#view") {
                        return .appBskyEmbedRecordViewMember(try Bluesky.AppBskyEmbedRecordViewMember.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .appBskyEmbedImagesView(let value): try Bluesky.AppBskyEmbedImagesView.coder.json(value)
                    case .appBskyEmbedVideoView(let value): try Bluesky.AppBskyEmbedVideoView.coder.json(value)
                    case .appBskyEmbedGalleryView(let value): try Bluesky.AppBskyEmbedGalleryView.coder.json(value)
                    case .appBskyEmbedExternalViewMember(let value): try Bluesky.AppBskyEmbedExternalViewMember.coder.json(value)
                    case .appBskyEmbedRecordViewMember(let value): try Bluesky.AppBskyEmbedRecordViewMember.coder.json(value)
                    case .appBskyEmbedRecordWithMediaView(let value): try Bluesky.AppBskyEmbedRecordWithMediaView.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
