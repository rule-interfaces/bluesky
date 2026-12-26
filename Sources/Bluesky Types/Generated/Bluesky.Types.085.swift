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
    public struct ComAtprotoAdminDefsAccountView: Hashable, Sendable, JSON.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        public var handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>
        @Named("indexedAt")
        public var indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var email: String?
        @Named("relatedRecords")
        public var relatedRecords: [JSON]?
        @Named("invitedBy")
        public var invitedBy: Bluesky.ComAtprotoServerDefsInviteCode?
        public var invites: [Bluesky.ComAtprotoServerDefsInviteCode]?
        @Named("invitesDisabled")
        public var invitesDisabled: Bool?
        @Named("emailConfirmedAt")
        public var emailConfirmedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("inviteNote")
        public var inviteNote: String?
        @Named("deactivatedAt")
        public var deactivatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("threatSignatures")
        public var threatSignatures: [Bluesky.ComAtprotoAdminDefsThreatSignature]?

        public init(
            did: Coder::Coder.Text<W3C.DID>,
            handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            email: String? = nil,
            relatedRecords: [JSON]? = nil,
            invitedBy: Bluesky.ComAtprotoServerDefsInviteCode? = nil,
            invites: [Bluesky.ComAtprotoServerDefsInviteCode]? = nil,
            invitesDisabled: Bool? = nil,
            emailConfirmedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            inviteNote: String? = nil,
            deactivatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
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
