public import Bluesky
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedExternalViewLivestream: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var title: String
        public var description: String
        public var active: Bool
        @Named("providerId")
        public var providerId: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        @Named("associatedRefs")
        public var associatedRefs: [Bluesky.ComAtprotoRepoStrongRef]?
        @Named("associatedProfiles")
        public var associatedProfiles: [Bluesky.AppBskyActorDefsProfileViewBasic]?
        public var image: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("startedAt")
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("endedAt")
        public var endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastSeenAt")
        public var lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            title: String,
            description: String,
            active: Bool,
            providerId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            associatedRefs: [Bluesky.ComAtprotoRepoStrongRef]? = nil,
            associatedProfiles: [Bluesky.AppBskyActorDefsProfileViewBasic]? = nil,
            image: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.uri = uri
            self.title = title
            self.description = description
            self.active = active
            self.providerId = providerId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.labels = labels
            self.associatedRefs = associatedRefs
            self.associatedProfiles = associatedProfiles
            self.image = image
            self.startedAt = startedAt
            self.endedAt = endedAt
            self.lastSeenAt = lastSeenAt
        }
    }
}
