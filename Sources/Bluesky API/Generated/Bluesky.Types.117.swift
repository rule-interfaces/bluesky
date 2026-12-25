import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoAdminDefsAccountView: Hashable, Sendable, JSON.Coded {
        public var did: String
        public var handle: String
        @Named("indexedAt")
        public var indexedAt: String
        public var email: String?
        @Named("relatedRecords")
        public var relatedRecords: [JSON]?
        @Named("invitedBy")
        public var invitedBy: Bluesky.ComAtprotoServerDefsInviteCode?
        public var invites: [Bluesky.ComAtprotoServerDefsInviteCode]?
        @Named("invitesDisabled")
        public var invitesDisabled: Bool?
        @Named("emailConfirmedAt")
        public var emailConfirmedAt: String?
        @Named("inviteNote")
        public var inviteNote: String?
        @Named("deactivatedAt")
        public var deactivatedAt: String?
        @Named("threatSignatures")
        public var threatSignatures: [Bluesky.ComAtprotoAdminDefsThreatSignature]?

        public init(
            did: String,
            handle: String,
            indexedAt: String,
            email: String? = nil,
            relatedRecords: [JSON]? = nil,
            invitedBy: Bluesky.ComAtprotoServerDefsInviteCode? = nil,
            invites: [Bluesky.ComAtprotoServerDefsInviteCode]? = nil,
            invitesDisabled: Bool? = nil,
            emailConfirmedAt: String? = nil,
            inviteNote: String? = nil,
            deactivatedAt: String? = nil,
            threatSignatures: [Bluesky.ComAtprotoAdminDefsThreatSignature]? = nil
        ) {
            self.did = did
            self.handle = handle
            self.indexedAt = indexedAt
            self.email = email
            self.relatedRecords = relatedRecords
            self.invitedBy = invitedBy
            self.invites = invites
            self.invitesDisabled = invitesDisabled
            self.emailConfirmedAt = emailConfirmedAt
            self.inviteNote = inviteNote
            self.deactivatedAt = deactivatedAt
            self.threatSignatures = threatSignatures
        }
    }
}
