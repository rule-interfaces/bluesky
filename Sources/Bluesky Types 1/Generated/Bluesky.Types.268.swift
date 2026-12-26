public import Bluesky
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedPostEntity: Hashable, Sendable, JSON.Coded {
        public var index: Bluesky.AppBskyFeedPostTextSlice
        public var type: String
        public var value: String

        public init(index: Bluesky.AppBskyFeedPostTextSlice, type: String, value: String) {
            self.index = index
            self.type = type
            self.value = value
        }
    }
}
