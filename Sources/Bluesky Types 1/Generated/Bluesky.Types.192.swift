public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyLabelerDefsLabelerViewerState: Hashable, Sendable, JSON.Coded {
        public var like: Coder::Coder.Text<Bluesky.ATProtocol.URI>?

        public init(like: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil) {
            self.like = like
        }
    }
}
