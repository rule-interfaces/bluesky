public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubject: Hashable, Sendable, JSON.Coded {
        public var ref: Bluesky.ComAtprotoRepoStrongRef
        public var view: Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubject.View
        @Named("bskyPostRef")
        public var bskyPostRef: Bluesky.ComAtprotoRepoStrongRef?
        @Named("bskyPostView")
        public var bskyPostView: Bluesky.AppBskyFeedDefsPostView?

        public init(
            ref: Bluesky.ComAtprotoRepoStrongRef,
            view: Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubject.View,
            bskyPostRef: Bluesky.ComAtprotoRepoStrongRef? = nil,
            bskyPostView: Bluesky.AppBskyFeedDefsPostView? = nil
        ) {
            self.ref = ref
            self.view = view
            self.bskyPostRef = bskyPostRef
            self.bskyPostView = bskyPostView
        }
    }
}

extension Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubject.View {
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

extension Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubject {
    public enum View: Hashable, Sendable, JSON.Coded {
        indirect case appBskyEmbedExternalViewArticleMember(Bluesky.AppBskyEmbedExternalViewArticleMember)
        indirect case appBskyEmbedExternalViewArticlePublicationMember(Bluesky.AppBskyEmbedExternalViewArticlePublicationMember)
        indirect case appBskyEmbedExternalViewGalleryMember(Bluesky.AppBskyEmbedExternalViewGalleryMember)
        indirect case appBskyEmbedExternalViewLivestreamMember(Bluesky.AppBskyEmbedExternalViewLivestreamMember)
        case other(JSON)
    }
}
