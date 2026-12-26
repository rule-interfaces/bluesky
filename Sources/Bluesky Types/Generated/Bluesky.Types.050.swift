public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedDefsTrendView: Hashable, Sendable, JSON.Coded {
        public var topic: String
        @Named("displayName")
        public var displayName: String
        public var link: String
        @Named("startedAt")
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("postCount")
        public var postCount: Int64
        public var actors: [Bluesky.AppBskyActorDefsProfileViewBasic]
        public var description: String?
        public var status: String?
        public var category: String?

        public init(
            topic: String,
            displayName: String,
            link: String,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            postCount: Int64,
            actors: [Bluesky.AppBskyActorDefsProfileViewBasic],
            description: String? = nil,
            status: String? = nil,
            category: String? = nil
        ) {
            self.topic = topic
            self.displayName = displayName
            self.link = link
            self.startedAt = startedAt
            self.postCount = postCount
            self.actors = actors
            self.description = description
            self.status = status
            self.category = category
        }
    }
}
