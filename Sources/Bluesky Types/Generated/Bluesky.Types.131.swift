public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedExternalViewMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyEmbedExternalViewMember.TypeValue
        public var external: Bluesky.AppBskyEmbedExternalViewExternal
        public var data: Bluesky.AppBskyEmbedExternalViewMember.Data?

        public init(external: Bluesky.AppBskyEmbedExternalViewExternal, data: Bluesky.AppBskyEmbedExternalViewMember.Data? = nil) {
            self.external = external
            self.data = data
            self.type = .appBskyEmbedExternalView
        }

        private init(type: Bluesky.AppBskyEmbedExternalViewMember.TypeValue, external: Bluesky.AppBskyEmbedExternalViewExternal, data: Bluesky.AppBskyEmbedExternalViewMember.Data?) {
            self.type = type
            self.external = external
            self.data = data
        }
    }
}

extension Bluesky.AppBskyEmbedExternalViewMember.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyEmbedExternalViewMember.Data {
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

extension Bluesky.AppBskyEmbedExternalViewMember {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyEmbedExternalView = "app.bsky.embed.external#view"
    }
}

extension Bluesky.AppBskyEmbedExternalViewMember {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case appBskyEmbedExternalViewArticleMember(Bluesky.AppBskyEmbedExternalViewArticleMember)
        indirect case appBskyEmbedExternalViewArticlePublicationMember(Bluesky.AppBskyEmbedExternalViewArticlePublicationMember)
        indirect case appBskyEmbedExternalViewGalleryMember(Bluesky.AppBskyEmbedExternalViewGalleryMember)
        indirect case appBskyEmbedExternalViewLivestreamMember(Bluesky.AppBskyEmbedExternalViewLivestreamMember)
        case other(JSON)
    }
}
