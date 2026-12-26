public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedDefsSkeletonTrend: Hashable, Sendable, JSON.Coded {
        public var topic: String
        @Named("displayName")
        public var displayName: String
        public var link: String
        @Named("startedAt")
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("postCount")
        public var postCount: Int64
        public var dids: [Coder::Coder.Text<W3C.DID>]
        public var description: String?
        public var status: String?
        public var category: String?

        public init(
            topic: String,
            displayName: String,
            link: String,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            postCount: Int64,
            dids: [Coder::Coder.Text<W3C.DID>],
            description: String? = nil,
            status: String? = nil,
            category: String? = nil
        ) {
            self.topic = topic
            self.displayName = displayName
            self.link = link
            self.startedAt = startedAt
            self.postCount = postCount
            self.dids = dids
            self.description = description
            self.status = status
            self.category = category
        }
    }
}
