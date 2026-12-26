public import Bluesky
public import Coder
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsBlockedAuthor: Hashable, Sendable, JSON.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        public var viewer: Bluesky.AppBskyActorDefsViewerState?

        public init(did: Coder::Coder.Text<W3C.DID>, viewer: Bluesky.AppBskyActorDefsViewerState? = nil) {
            self.did = did
            self.viewer = viewer
        }
    }
}
