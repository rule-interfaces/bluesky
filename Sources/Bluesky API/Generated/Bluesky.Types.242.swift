import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsStatusView: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var record: JSON
        public var uri: String?
        public var cid: String?
        public var embed: Bluesky.AppBskyEmbedExternalViewMember?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        @Named("expiresAt")
        public var expiresAt: String?
        @Named("isActive")
        public var isActive: Bool?
        @Named("isDisabled")
        public var isDisabled: Bool?

        public init(
            status: String,
            record: JSON,
            uri: String? = nil,
            cid: String? = nil,
            embed: Bluesky.AppBskyEmbedExternalViewMember? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            expiresAt: String? = nil,
            isActive: Bool? = nil,
            isDisabled: Bool? = nil
        ) {
            self.status = status
            self.record = record
            self.uri = uri
            self.cid = cid
            self.embed = embed
            self.labels = labels
            self.expiresAt = expiresAt
            self.isActive = isActive
            self.isDisabled = isDisabled
        }
    }
}
