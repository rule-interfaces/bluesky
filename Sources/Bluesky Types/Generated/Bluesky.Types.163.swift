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
    public struct AppBskyEmbedRecordViewRecord: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyEmbedRecordViewRecord.TypeValue
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        public var author: Bluesky.AppBskyActorDefsProfileViewBasic
        public var value: JSON
        @Named("indexedAt")
        public var indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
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
        public var editedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            author: Bluesky.AppBskyActorDefsProfileViewBasic,
            value: JSON,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            replyCount: Int64? = nil,
            repostCount: Int64? = nil,
            likeCount: Int64? = nil,
            quoteCount: Int64? = nil,
            opThreadPostIndex: Int64? = nil,
            opThreadPostCount: Int64? = nil,
            embeds: [Bluesky.AppBskyEmbedRecordViewRecord.Embeds]? = nil,
            editedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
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
            self.type = .appBskyEmbedRecordViewRecord
        }

        private init(
            type: Bluesky.AppBskyEmbedRecordViewRecord.TypeValue,
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            author: Bluesky.AppBskyActorDefsProfileViewBasic,
            value: JSON,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]?,
            replyCount: Int64?,
            repostCount: Int64?,
            likeCount: Int64?,
            quoteCount: Int64?,
            opThreadPostIndex: Int64?,
            opThreadPostCount: Int64?,
            embeds: [Bluesky.AppBskyEmbedRecordViewRecord.Embeds]?,
            editedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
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

extension Bluesky.AppBskyEmbedRecordViewRecord.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyEmbedRecordViewRecord.Embeds {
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

extension Bluesky.AppBskyEmbedRecordViewRecord {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyEmbedRecordViewRecord = "app.bsky.embed.record#viewRecord"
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
    }
}
