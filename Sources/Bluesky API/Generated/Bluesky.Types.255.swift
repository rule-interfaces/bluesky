import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsReasonRepost: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var by: Bluesky.AppBskyActorDefsProfileViewBasic
        @Named("indexedAt")
        public var indexedAt: String
        public var uri: String?
        public var cid: String?

        public init(type: String, by: Bluesky.AppBskyActorDefsProfileViewBasic, indexedAt: String, uri: String? = nil, cid: String? = nil) {
            self.type = type
            self.by = by
            self.indexedAt = indexedAt
            self.uri = uri
            self.cid = cid
        }
    }
}
