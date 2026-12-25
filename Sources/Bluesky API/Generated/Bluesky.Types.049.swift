import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsPostViewMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var uri: String
        public var cid: String
        public var author: Bluesky.AppBskyActorDefsProfileViewBasic
        public var record: JSON
        @Named("indexedAt")
        public var indexedAt: String
        public var embed: Bluesky.AppBskyFeedDefsPostViewMember.Embed?
        @Named("bookmarkCount")
        public var bookmarkCount: Int64?
        @Named("replyCount")
        public var replyCount: Int64?
        @Named("repostCount")
        public var repostCount: Int64?
        @Named("likeCount")
        public var likeCount: Int64?
        @Named("quoteCount")
        public var quoteCount: Int64?
        @Named("viewCount")
        public var viewCount: Int64?
        @Named("editedAt")
        public var editedAt: String?
        public var viewer: Bluesky.AppBskyFeedDefsViewerState?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        public var threadgate: Bluesky.AppBskyFeedDefsThreadgateView?
        public var debug: JSON?

        public init(
            type: String,
            uri: String,
            cid: String,
            author: Bluesky.AppBskyActorDefsProfileViewBasic,
            record: JSON,
            indexedAt: String,
            embed: Bluesky.AppBskyFeedDefsPostViewMember.Embed? = nil,
            bookmarkCount: Int64? = nil,
            replyCount: Int64? = nil,
            repostCount: Int64? = nil,
            likeCount: Int64? = nil,
            quoteCount: Int64? = nil,
            viewCount: Int64? = nil,
            editedAt: String? = nil,
            viewer: Bluesky.AppBskyFeedDefsViewerState? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            threadgate: Bluesky.AppBskyFeedDefsThreadgateView? = nil,
            debug: JSON? = nil
        ) {
            self.type = type
            self.uri = uri
            self.cid = cid
            self.author = author
            self.record = record
            self.indexedAt = indexedAt
            self.embed = embed
            self.bookmarkCount = bookmarkCount
            self.replyCount = replyCount
            self.repostCount = repostCount
            self.likeCount = likeCount
            self.quoteCount = quoteCount
            self.viewCount = viewCount
            self.editedAt = editedAt
            self.viewer = viewer
            self.labels = labels
            self.threadgate = threadgate
            self.debug = debug
        }
    }
}

extension Bluesky.AppBskyFeedDefsPostViewMember {
    public enum Embed: Hashable, Sendable, JSON.Coded {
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
