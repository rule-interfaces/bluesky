public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereExploreGalleryRecommendationsGallery: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.uri = uri
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereExplorePublicationRecommendationsPublication: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        @Named("feedContext")
        public var feedContext: String?

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, feedContext: String? = nil) {
            self.uri = uri
            self.feedContext = feedContext
        }
    }
}
