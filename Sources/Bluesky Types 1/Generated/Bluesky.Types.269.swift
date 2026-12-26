public import Bluesky
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedPostReplyRef: Hashable, Sendable, JSON.Coded {
        public var root: Bluesky.ComAtprotoRepoStrongRef
        public var parent: Bluesky.ComAtprotoRepoStrongRef

        public init(root: Bluesky.ComAtprotoRepoStrongRef, parent: Bluesky.ComAtprotoRepoStrongRef) {
            self.root = root
            self.parent = parent
        }
    }
}
