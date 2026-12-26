public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyGraphDefsListViewerState: Hashable, Sendable, JSON.Coded {
        public var muted: Bool?
        public var blocked: Coder::Coder.Text<Bluesky.ATProtocol.URI>?
        @Named("referenceListOptOut")
        public var referenceListOptOut: Coder::Coder.Text<Bluesky.ATProtocol.URI>?

        public init(muted: Bool? = nil, blocked: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil, referenceListOptOut: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil) {
            self.muted = muted
            self.blocked = blocked
            self.referenceListOptOut = referenceListOptOut
        }
    }
}
