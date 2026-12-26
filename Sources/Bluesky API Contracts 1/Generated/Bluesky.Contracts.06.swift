public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_Form
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension BlueskyContracts1.App.Bsky {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EmbedValue: EmbedValue.Interface, Sendable {
        public protocol Interface {
            func getEmbedExternalView(
                _ query: BlueskyContracts1.App.Bsky.EmbedValue.Request.GetEmbedExternalViewQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.EmbedValue.Reply.GetEmbedExternalView
        }
    }
}

extension BlueskyContracts1.App.Bsky.EmbedValue: HTTP.Interface {}

extension BlueskyContracts1.App.Bsky.EmbedValue.GetEmbedExternalView: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.embed.getEmbedExternalView"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.EmbedValue.Request.GetEmbedExternalViewQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.EmbedValue {
    public enum Request {}
}

extension BlueskyContracts1.App.Bsky.EmbedValue.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetEmbedExternalViewQuery: Hashable, Sendable, Form.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("canonicalUri")
        public var canonicalUri: Coder::Coder.Text<Bluesky.ATProtocol.URI>?
        public var uris: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, canonicalUri: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil, uris: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]? = nil) {
            self.url = url
            self.canonicalUri = canonicalUri
            self.uris = uris
        }
    }
}

extension BlueskyContracts1.App.Bsky.EmbedValue {
    public enum Reply {}
}

extension BlueskyContracts1.App.Bsky.EmbedValue.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetEmbedExternalView: Hashable, Sendable, JSON.Coded {
        public var view: Bluesky.AppBskyEmbedExternalView?
        public var data: BlueskyContracts1.App.Bsky.EmbedValue.Reply.GetEmbedExternalView.Data?
        @Named("associatedRefs")
        public var associatedRefs: [Bluesky.ComAtprotoRepoStrongRef]?
        @Named("associatedRecords")
        public var associatedRecords: [JSON]?
        @Named("unverifiedAssociatedRefs")
        public var unverifiedAssociatedRefs: [Bluesky.ComAtprotoRepoStrongRef]?
        @Named("unverifiedAssociatedRecords")
        public var unverifiedAssociatedRecords: [JSON]?
        @Named("validationErrors")
        public var validationErrors: [Bluesky.AppBskyEmbedGetEmbedExternalViewValidationError]?

        public init(
            view: Bluesky.AppBskyEmbedExternalView? = nil,
            data: BlueskyContracts1.App.Bsky.EmbedValue.Reply.GetEmbedExternalView.Data? = nil,
            associatedRefs: [Bluesky.ComAtprotoRepoStrongRef]? = nil,
            associatedRecords: [JSON]? = nil,
            unverifiedAssociatedRefs: [Bluesky.ComAtprotoRepoStrongRef]? = nil,
            unverifiedAssociatedRecords: [JSON]? = nil,
            validationErrors: [Bluesky.AppBskyEmbedGetEmbedExternalViewValidationError]? = nil
        ) {
            self.view = view
            self.data = data
            self.associatedRefs = associatedRefs
            self.associatedRecords = associatedRecords
            self.unverifiedAssociatedRefs = unverifiedAssociatedRefs
            self.unverifiedAssociatedRecords = unverifiedAssociatedRecords
            self.validationErrors = validationErrors
        }
    }
}

extension BlueskyContracts1.App.Bsky.EmbedValue.Reply.GetEmbedExternalView.Data {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("app.bsky.embed.external#viewGallery") {
                    return .appBskyEmbedExternalViewGalleryMember(try Bluesky.AppBskyEmbedExternalViewGalleryMember.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.embed.external#viewLivestream") {
                    return .appBskyEmbedExternalViewLivestreamMember(try Bluesky.AppBskyEmbedExternalViewLivestreamMember.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.embed.external#viewArticle") {
                    return .appBskyEmbedExternalViewArticleMember(try Bluesky.AppBskyEmbedExternalViewArticleMember.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.embed.external#viewArticlePublication") {
                    return .appBskyEmbedExternalViewArticlePublicationMember(try Bluesky.AppBskyEmbedExternalViewArticlePublicationMember.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appBskyEmbedExternalViewArticleMember(let value): try Bluesky.AppBskyEmbedExternalViewArticleMember.coder.json(value)
                case .appBskyEmbedExternalViewArticlePublicationMember(let value): try Bluesky.AppBskyEmbedExternalViewArticlePublicationMember.coder.json(value)
                case .appBskyEmbedExternalViewGalleryMember(let value): try Bluesky.AppBskyEmbedExternalViewGalleryMember.coder.json(value)
                case .appBskyEmbedExternalViewLivestreamMember(let value): try Bluesky.AppBskyEmbedExternalViewLivestreamMember.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BlueskyContracts1.App.Bsky.EmbedValue.Reply.GetEmbedExternalView {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case appBskyEmbedExternalViewArticleMember(Bluesky.AppBskyEmbedExternalViewArticleMember)
        indirect case appBskyEmbedExternalViewArticlePublicationMember(Bluesky.AppBskyEmbedExternalViewArticlePublicationMember)
        indirect case appBskyEmbedExternalViewGalleryMember(Bluesky.AppBskyEmbedExternalViewGalleryMember)
        indirect case appBskyEmbedExternalViewLivestreamMember(Bluesky.AppBskyEmbedExternalViewLivestreamMember)
        case other(JSON)
    }
}
