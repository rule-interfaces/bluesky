import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyGraphDefsStarterPackViewBasic: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var cid: String
        public var record: JSON
        public var creator: Bluesky.AppBskyActorDefsProfileViewBasic
        @Named("indexedAt")
        public var indexedAt: String
        @Named("listItemCount")
        public var listItemCount: Int64?
        @Named("joinedWeekCount")
        public var joinedWeekCount: Int64?
        @Named("joinedAllTimeCount")
        public var joinedAllTimeCount: Int64?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?

        public init(
            uri: String,
            cid: String,
            record: JSON,
            creator: Bluesky.AppBskyActorDefsProfileViewBasic,
            indexedAt: String,
            listItemCount: Int64? = nil,
            joinedWeekCount: Int64? = nil,
            joinedAllTimeCount: Int64? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil
        ) {
            self.uri = uri
            self.cid = cid
            self.record = record
            self.creator = creator
            self.indexedAt = indexedAt
            self.listItemCount = listItemCount
            self.joinedWeekCount = joinedWeekCount
            self.joinedAllTimeCount = joinedAllTimeCount
            self.labels = labels
        }
    }
}
