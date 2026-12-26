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
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetAtmosphereTimelineV2ActivityItem: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityItem.TypeValue
        public var ref: Bluesky.ComAtprotoRepoStrongRef
        public var collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>
        @Named("indexedAt")
        public var indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var actor: Coder::Coder.Text<W3C.DID>
        public var subject: Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubject
        @Named("relatedActivity")
        public var relatedActivity: [Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityItemRelatedActivity]?

        public init(
            ref: Bluesky.ComAtprotoRepoStrongRef,
            collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            actor: Coder::Coder.Text<W3C.DID>,
            subject: Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubject,
            relatedActivity: [Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityItemRelatedActivity]? = nil
        ) {
            self.ref = ref
            self.collection = collection
            self.indexedAt = indexedAt
            self.actor = actor
            self.subject = subject
            self.relatedActivity = relatedActivity
            self.type = .appBskyUnspeccedGetAtmosphereTimelineV2ActivityItem
        }

        private init(
            type: Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityItem.TypeValue,
            ref: Bluesky.ComAtprotoRepoStrongRef,
            collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            actor: Coder::Coder.Text<W3C.DID>,
            subject: Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubject,
            relatedActivity: [Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityItemRelatedActivity]?
        ) {
            self.type = type
            self.ref = ref
            self.collection = collection
            self.indexedAt = indexedAt
            self.actor = actor
            self.subject = subject
            self.relatedActivity = relatedActivity
        }
    }
}

extension Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityItem.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyUnspeccedGetAtmosphereTimelineV2ActivityItem = "app.bsky.unspecced.getAtmosphereTimelineV2#activityItem"
    }
}
