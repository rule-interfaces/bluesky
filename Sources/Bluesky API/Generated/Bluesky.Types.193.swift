import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsRepoViewDetailMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var did: String
        public var handle: String
        @Named("relatedRecords")
        public var relatedRecords: [JSON]
        @Named("indexedAt")
        public var indexedAt: String
        public var moderation: Bluesky.ToolsOzoneModerationDefsModerationDetail
        public var email: String?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?
        @Named("invitedBy")
        public var invitedBy: Bluesky.ComAtprotoServerDefsInviteCode?
        public var invites: [Bluesky.ComAtprotoServerDefsInviteCode]?
        @Named("invitesDisabled")
        public var invitesDisabled: Bool?
        @Named("inviteNote")
        public var inviteNote: String?
        @Named("emailConfirmedAt")
        public var emailConfirmedAt: String?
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
            moderation: Bluesky.ToolsOzoneModerationDefsModerationDetail,
            email: String? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil,
            invitedBy: Bluesky.ComAtprotoServerDefsInviteCode? = nil,
            invites: [Bluesky.ComAtprotoServerDefsInviteCode]? = nil,
            invitesDisabled: Bool? = nil,
            inviteNote: String? = nil,
            emailConfirmedAt: String? = nil,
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
            self.labels = labels
            self.invitedBy = invitedBy
            self.invites = invites
            self.invitesDisabled = invitesDisabled
            self.inviteNote = inviteNote
            self.emailConfirmedAt = emailConfirmedAt
            self.deactivatedAt = deactivatedAt
            self.threatSignatures = threatSignatures
        }
    }
}
