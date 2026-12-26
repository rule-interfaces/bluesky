public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDescribeFeedGeneratorFeed: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.uri = uri
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDescribeFeedGeneratorLinks: Hashable, Sendable, JSON.Coded {
        @Named("privacyPolicy")
        public var privacyPolicy: String?
        @Named("termsOfService")
        public var termsOfService: String?

        public init(privacyPolicy: String? = nil, termsOfService: String? = nil) {
            self.privacyPolicy = privacyPolicy
            self.termsOfService = termsOfService
        }
    }
}
