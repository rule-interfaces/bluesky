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
    public struct AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubjectGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubjectGroup.TypeValue
        public var collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>
        @Named("indexedAt")
        public var indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var subject: Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubject
        public var activities: [Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubjectGroupItem]

        public init(
            collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            subject: Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubject,
            activities: [Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubjectGroupItem]
        ) {
            self.collection = collection
            self.indexedAt = indexedAt
            self.subject = subject
            self.activities = activities
            self.type = .appBskyUnspeccedGetAtmosphereTimelineV2ActivitySubjectGroup
        }

        private init(
            type: Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubjectGroup.TypeValue,
            collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            subject: Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubject,
            activities: [Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubjectGroupItem]
        ) {
            self.type = type
            self.collection = collection
            self.indexedAt = indexedAt
            self.subject = subject
            self.activities = activities
        }
    }
}

extension Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubjectGroup.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyUnspeccedGetAtmosphereTimelineV2ActivitySubjectGroup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyUnspeccedGetAtmosphereTimelineV2ActivitySubjectGroup = "app.bsky.unspecced.getAtmosphereTimelineV2#activitySubjectGroup"
    }
}
