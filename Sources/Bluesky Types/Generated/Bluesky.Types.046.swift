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
    public struct AppBskyUnspeccedGetAtmosphereTimelineV2ActivityActorGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityActorGroup.TypeValue
        public var collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>
        @Named("indexedAt")
        public var indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var actor: Coder::Coder.Text<W3C.DID>
        public var subjects: [Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubject]
        public var activities: [Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityActorGroupItem]

        public init(
            collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            actor: Coder::Coder.Text<W3C.DID>,
            subjects: [Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubject],
            activities: [Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityActorGroupItem]
        ) {
            self.collection = collection
            self.indexedAt = indexedAt
            self.actor = actor
            self.subjects = subjects
            self.activities = activities
            self.type = .appBskyUnspeccedGetAtmosphereTimelineV2ActivityActorGroup
        }

        private init(
            type: Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityActorGroup.TypeValue,
            collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            actor: Coder::Coder.Text<W3C.DID>,
            subjects: [Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubject],
            activities: [Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityActorGroupItem]
        ) {
            self.type = type
            self.collection = collection
            self.indexedAt = indexedAt
            self.actor = actor
            self.subjects = subjects
            self.activities = activities
        }
    }
}

extension Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityActorGroup.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivityActorGroup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyUnspeccedGetAtmosphereTimelineV2ActivityActorGroup = "app.bsky.unspecced.getAtmosphereTimelineV2#activityActorGroup"
    }
}
