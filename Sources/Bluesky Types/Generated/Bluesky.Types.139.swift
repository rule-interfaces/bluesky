public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereExploreTabLivestreamItem: Hashable, Sendable, JSON.Coded {
        public var featured: Bool
        public var view: Bluesky.AppBskyEmbedExternalViewLivestream
        @Named("bskyPostRef")
        public var bskyPostRef: Bluesky.ComAtprotoRepoStrongRef?
        @Named("viewBskyPost")
        public var viewBskyPost: Bluesky.AppBskyFeedDefsPostView?

        public init(featured: Bool, view: Bluesky.AppBskyEmbedExternalViewLivestream, bskyPostRef: Bluesky.ComAtprotoRepoStrongRef? = nil, viewBskyPost: Bluesky.AppBskyFeedDefsPostView? = nil) {
            self.featured = featured
            self.view = view
            self.bskyPostRef = bskyPostRef
            self.viewBskyPost = viewBskyPost
        }
    }
}
