public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsThreadgateView: Hashable, Sendable, JSON.Coded {
        public var uri: String?
        public var cid: String?
        public var record: JSON?
        public var lists: [Bluesky.AppBskyGraphDefsListViewBasic]?

        public init(uri: String? = nil, cid: String? = nil, record: JSON? = nil, lists: [Bluesky.AppBskyGraphDefsListViewBasic]? = nil) {
            self.uri = uri
            self.cid = cid
            self.record = record
            self.lists = lists
        }
    }
}
