public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsProfileLinkView: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var cid: String
        public var url: String
        public var title: String?
        public var icon: String?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?

        public init(uri: String, cid: String, url: String, title: String? = nil, icon: String? = nil, labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil) {
            self.uri = uri
            self.cid = cid
            self.url = url
            self.title = title
            self.icon = icon
            self.labels = labels
        }
    }
}
