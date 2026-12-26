public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsPostViewMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyFeedDefsPostViewMember.TypeValue
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        public var author: Bluesky.AppBskyActorDefsProfileViewBasic
        public var record: JSON
        @Named("indexedAt")
        public var indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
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
        public var editedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var viewer: Bluesky.AppBskyFeedDefsViewerState?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        public var threadgate: Bluesky.AppBskyFeedDefsThreadgateView?
        public var debug: JSON?

        public init(
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            author: Bluesky.AppBskyActorDefsProfileViewBasic,
            record: JSON,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            embed: Bluesky.AppBskyFeedDefsPostViewMember.Embed? = nil,
            bookmarkCount: Int64? = nil,
            replyCount: Int64? = nil,
            repostCount: Int64? = nil,
            likeCount: Int64? = nil,
            quoteCount: Int64? = nil,
            viewCount: Int64? = nil,
            editedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            viewer: Bluesky.AppBskyFeedDefsViewerState? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            threadgate: Bluesky.AppBskyFeedDefsThreadgateView? = nil,
            debug: JSON? = nil
        ) {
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
            self.type = .appBskyFeedDefsPostView
        }

        private init(
            type: Bluesky.AppBskyFeedDefsPostViewMember.TypeValue,
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            author: Bluesky.AppBskyActorDefsProfileViewBasic,
            record: JSON,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            embed: Bluesky.AppBskyFeedDefsPostViewMember.Embed?,
            bookmarkCount: Int64?,
            replyCount: Int64?,
            repostCount: Int64?,
            likeCount: Int64?,
            quoteCount: Int64?,
            viewCount: Int64?,
            editedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            viewer: Bluesky.AppBskyFeedDefsViewerState?,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]?,
            threadgate: Bluesky.AppBskyFeedDefsThreadgateView?,
            debug: JSON?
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

extension Bluesky.AppBskyFeedDefsPostViewMember.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyFeedDefsPostViewMember.Embed {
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
                if json.isObject && json["$type"] == .string("app.bsky.embed.record#view") { return .appBskyEmbedRecordViewMember(try Bluesky.AppBskyEmbedRecordViewMember.coder.parse(json: json)) }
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

extension Bluesky.AppBskyFeedDefsPostViewMember {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyFeedDefsPostView = "app.bsky.feed.defs#postView"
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
    }
}
