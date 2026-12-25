public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsBlockedAuthor: Hashable, Sendable, JSON.Coded {
        public var did: String
        public var viewer: Bluesky.AppBskyActorDefsViewerState?

        public init(did: String, viewer: Bluesky.AppBskyActorDefsViewerState? = nil) {
            self.did = did
            self.viewer = viewer
        }
    }
}
