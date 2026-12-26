public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereRecommendedActivityItem: Hashable, Sendable, JSON.Coded {
        public var view: Bluesky.AppBskyUnspeccedGetAtmosphereRecommendedActivityItem.View
        @Named("feedContext")
        public var feedContext: String?

        public init(view: Bluesky.AppBskyUnspeccedGetAtmosphereRecommendedActivityItem.View, feedContext: String? = nil) {
            self.view = view
            self.feedContext = feedContext
        }
    }
}

extension Bluesky.AppBskyUnspeccedGetAtmosphereRecommendedActivityItem.View {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("app.bsky.embed.external#viewGallery") {
                    return .appBskyEmbedExternalViewGalleryMember(try Bluesky.AppBskyEmbedExternalViewGalleryMember.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.embed.external#viewArticle") {
                    return .appBskyEmbedExternalViewArticleMember(try Bluesky.AppBskyEmbedExternalViewArticleMember.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appBskyEmbedExternalViewArticleMember(let value): try Bluesky.AppBskyEmbedExternalViewArticleMember.coder.json(value)
                case .appBskyEmbedExternalViewGalleryMember(let value): try Bluesky.AppBskyEmbedExternalViewGalleryMember.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Bluesky.AppBskyUnspeccedGetAtmosphereRecommendedActivityItem {
    public enum View: Hashable, Sendable, JSON.Coded {
        indirect case appBskyEmbedExternalViewArticleMember(Bluesky.AppBskyEmbedExternalViewArticleMember)
        indirect case appBskyEmbedExternalViewGalleryMember(Bluesky.AppBskyEmbedExternalViewGalleryMember)
        case other(JSON)
    }
}
