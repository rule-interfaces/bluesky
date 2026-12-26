public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsThreadContext: Hashable, Sendable, JSON.Coded {
        @Named("rootAuthorLike")
        public var rootAuthorLike: Coder::Coder.Text<Bluesky.ATProtocol.URI>?

        public init(rootAuthorLike: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil) {
            self.rootAuthorLike = rootAuthorLike
        }
    }
}
