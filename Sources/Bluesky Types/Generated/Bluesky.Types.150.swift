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
    public struct ToolsOzoneModerationDefsRepoViewMember: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsRepoViewMember.TypeValue
        public var did: Coder::Coder.Text<W3C.DID>
        public var handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>
        @Named("relatedRecords")
        public var relatedRecords: [JSON]
        @Named("indexedAt")
        public var indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var moderation: Bluesky.ToolsOzoneModerationDefsModeration
        public var email: String?
        @Named("invitedBy")
        public var invitedBy: Bluesky.ComAtprotoServerDefsInviteCode?
        @Named("invitesDisabled")
        public var invitesDisabled: Bool?
        @Named("inviteNote")
        public var inviteNote: String?
        @Named("deactivatedAt")
        public var deactivatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("threatSignatures")
        public var threatSignatures: [Bluesky.ComAtprotoAdminDefsThreatSignature]?

        public init(
            did: Coder::Coder.Text<W3C.DID>,
            handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>,
            relatedRecords: [JSON],
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            moderation: Bluesky.ToolsOzoneModerationDefsModeration,
            email: String? = nil,
            invitedBy: Bluesky.ComAtprotoServerDefsInviteCode? = nil,
            invitesDisabled: Bool? = nil,
            inviteNote: String? = nil,
            deactivatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            threatSignatures: [Bluesky.ComAtprotoAdminDefsThreatSignature]? = nil
        ) {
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
            self.type = .toolsOzoneModerationDefsRepoView
        }

        private init(
            type: Bluesky.ToolsOzoneModerationDefsRepoViewMember.TypeValue,
            did: Coder::Coder.Text<W3C.DID>,
            handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>,
            relatedRecords: [JSON],
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            moderation: Bluesky.ToolsOzoneModerationDefsModeration,
            email: String?,
            invitedBy: Bluesky.ComAtprotoServerDefsInviteCode?,
            invitesDisabled: Bool?,
            inviteNote: String?,
            deactivatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            threatSignatures: [Bluesky.ComAtprotoAdminDefsThreatSignature]?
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

extension Bluesky.ToolsOzoneModerationDefsRepoViewMember.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsRepoViewMember {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsRepoView = "tools.ozone.moderation.defs#repoView"
    }
}
