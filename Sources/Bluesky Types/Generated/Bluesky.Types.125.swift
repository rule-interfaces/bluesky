public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedExternalViewGalleryViewerState: Hashable, Sendable, JSON.Coded {
        public var like: Coder::Coder.Text<Bluesky.ATProtocol.URI>?
        @Named("knownLikers")
        public var knownLikers: [Bluesky.AppBskyActorDefsProfileViewBasic]?
        @Named("knownLikerCount")
        public var knownLikerCount: Int64?

        public init(like: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil, knownLikers: [Bluesky.AppBskyActorDefsProfileViewBasic]? = nil, knownLikerCount: Int64? = nil) {
            self.like = like
            self.knownLikers = knownLikers
            self.knownLikerCount = knownLikerCount
        }
    }
}
