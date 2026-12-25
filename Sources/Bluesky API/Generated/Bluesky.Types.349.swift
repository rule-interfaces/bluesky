import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsRepoViewMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var did: String
        public var handle: String
        @Named("relatedRecords")
        public var relatedRecords: [JSON]
        @Named("indexedAt")
        public var indexedAt: String
        public var moderation: Bluesky.ToolsOzoneModerationDefsModeration
        public var email: String?
        @Named("invitedBy")
        public var invitedBy: Bluesky.ComAtprotoServerDefsInviteCode?
        @Named("invitesDisabled")
        public var invitesDisabled: Bool?
        @Named("inviteNote")
        public var inviteNote: String?
        @Named("deactivatedAt")
        public var deactivatedAt: String?
        @Named("threatSignatures")
        public var threatSignatures: [Bluesky.ComAtprotoAdminDefsThreatSignature]?

        public init(
            type: String,
            did: String,
            handle: String,
            relatedRecords: [JSON],
            indexedAt: String,
            moderation: Bluesky.ToolsOzoneModerationDefsModeration,
            email: String? = nil,
            invitedBy: Bluesky.ComAtprotoServerDefsInviteCode? = nil,
            invitesDisabled: Bool? = nil,
            inviteNote: String? = nil,
            deactivatedAt: String? = nil,
            threatSignatures: [Bluesky.ComAtprotoAdminDefsThreatSignature]? = nil
        ) {
            self.type = type
            self.did = did
            self.handle = handle
            self.relatedRecords = relatedRecords
            self.indexedAt = indexedAt
            self.moderation = moderation
            self.email = email
            self.invitedBy = invitedBy
            self.invitesDisabled = invitesDisabled
            self.inviteNote = inviteNote
            self.deactivatedAt = deactivatedAt
            self.threatSignatures = threatSignatures
        }
    }
}
