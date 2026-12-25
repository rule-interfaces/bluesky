public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyLabelerDefsLabelerViewerState: Hashable, Sendable, JSON.Coded {
        public var like: String?

        public init(like: String? = nil) {
            self.like = like
        }
    }
}
