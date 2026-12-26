public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyGraphDefsStarterPackViewBasic: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        public var record: JSON
        public var creator: Bluesky.AppBskyActorDefsProfileViewBasic
        @Named("indexedAt")
        public var indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("listItemCount")
        public var listItemCount: Int64?
        @Named("joinedWeekCount")
        public var joinedWeekCount: Int64?
        @Named("joinedAllTimeCount")
        public var joinedAllTimeCount: Int64?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?

        public init(
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            record: JSON,
            creator: Bluesky.AppBskyActorDefsProfileViewBasic,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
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
