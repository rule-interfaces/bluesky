import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedExternalViewGalleryViewerState: Hashable, Sendable, JSON.Coded {
        public var like: String?
        @Named("knownLikers")
        public var knownLikers: [Bluesky.AppBskyActorDefsProfileViewBasic]?
        @Named("knownLikerCount")
        public var knownLikerCount: Int64?

        public init(like: String? = nil, knownLikers: [Bluesky.AppBskyActorDefsProfileViewBasic]? = nil, knownLikerCount: Int64? = nil) {
            self.like = like
            self.knownLikers = knownLikers
            self.knownLikerCount = knownLikerCount
        }
    }
}
