public import Bluesky
public import Bluesky_API_Contracts_2
public import Bluesky_AT_Protocol
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
public import W3C_DID

extension Bluesky.Path.Com.Atproto {
    public struct Admin: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Com.Atproto {
    public var admin: Bluesky.Path.Com.Atproto.Admin { .init(contract: contract) }
}

extension Bluesky.Path.Com.Atproto.Admin {
    public func deleteAccount(did: Coder::Coder.Text<W3C.DID>) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.admin.deleteAccount(BlueskyContracts2.Com.Atproto.Admin.Request.DeleteAccount(did: did))
    }

    public func disableAccountInvites(account: Coder::Coder.Text<W3C.DID>, note: String? = nil) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.admin.disableAccountInvites(BlueskyContracts2.Com.Atproto.Admin.Request.DisableAccountInvites(account: account, note: note))
    }

    public func disableInviteCodes(codes: [String]? = nil, accounts: [String]? = nil) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.admin.disableInviteCodes(BlueskyContracts2.Com.Atproto.Admin.Request.DisableInviteCodes(codes: codes, accounts: accounts))
    }

    public func enableAccountInvites(account: Coder::Coder.Text<W3C.DID>, note: String? = nil) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.admin.enableAccountInvites(BlueskyContracts2.Com.Atproto.Admin.Request.EnableAccountInvites(account: account, note: note))
    }

    public func getAccountInfo(did: Coder::Coder.Text<W3C.DID>) async throws(Bluesky.Failure) -> Bluesky.ComAtprotoAdminDefsAccountView {
        try await self.contract.com.atproto.admin.getAccountInfo(BlueskyContracts2.Com.Atproto.Admin.Request.GetAccountInfoQuery(did: did))
    }

    public func getAccountInfos(dids: [Coder::Coder.Text<W3C.DID>]) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Admin.Reply.GetAccountInfos {
        try await self.contract.com.atproto.admin.getAccountInfos(BlueskyContracts2.Com.Atproto.Admin.Request.GetAccountInfosQuery(dids: dids))
    }

    public func getInviteCodes(sort: String? = nil, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Admin.Reply.GetInviteCodes {
        try await self.contract.com.atproto.admin.getInviteCodes(BlueskyContracts2.Com.Atproto.Admin.Request.GetInviteCodesQuery(sort: sort, limit: limit, cursor: cursor))
    }

    public func getSubjectStatus(
        did: Coder::Coder.Text<W3C.DID>? = nil,
        uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil,
        blob: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Admin.Reply.GetSubjectStatus {
        try await self.contract.com.atproto.admin.getSubjectStatus(BlueskyContracts2.Com.Atproto.Admin.Request.GetSubjectStatusQuery(did: did, uri: uri, blob: blob))
    }

    public func searchAccounts(email: String? = nil, cursor: String? = nil, limit: Int64? = nil) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Admin.Reply.SearchAccounts {
        try await self.contract.com.atproto.admin.searchAccounts(BlueskyContracts2.Com.Atproto.Admin.Request.SearchAccountsQuery(email: email, cursor: cursor, limit: limit))
    }

    public func sendEmail(
        recipientDid: Coder::Coder.Text<W3C.DID>,
        content: String,
        senderDid: Coder::Coder.Text<W3C.DID>,
        subject: String? = nil,
        comment: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Admin.Reply.SendEmail {
        try await self.contract.com.atproto.admin.sendEmail(
            BlueskyContracts2.Com.Atproto.Admin.Request.SendEmail(recipientDid: recipientDid, content: content, senderDid: senderDid, subject: subject, comment: comment)
        )
    }

    public func updateAccountEmail(account: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>, email: String) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.admin.updateAccountEmail(BlueskyContracts2.Com.Atproto.Admin.Request.UpdateAccountEmail(account: account, email: email))
    }

    public func updateAccountHandle(did: Coder::Coder.Text<W3C.DID>, handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.admin.updateAccountHandle(BlueskyContracts2.Com.Atproto.Admin.Request.UpdateAccountHandle(did: did, handle: handle))
    }

    public func updateAccountPassword(did: Coder::Coder.Text<W3C.DID>, password: String) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.admin.updateAccountPassword(BlueskyContracts2.Com.Atproto.Admin.Request.UpdateAccountPassword(did: did, password: password))
    }

    public func updateAccountSigningKey(did: Coder::Coder.Text<W3C.DID>, signingKey: Coder::Coder.Text<W3C.DID>) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.admin.updateAccountSigningKey(BlueskyContracts2.Com.Atproto.Admin.Request.UpdateAccountSigningKey(did: did, signingKey: signingKey))
    }

    public func updateSubjectStatus(
        subject: BlueskyContracts2.Com.Atproto.Admin.Request.UpdateSubjectStatus.Subject,
        takedown: Bluesky.ComAtprotoAdminDefsStatusAttr? = nil,
        deactivated: Bluesky.ComAtprotoAdminDefsStatusAttr? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Admin.Reply.UpdateSubjectStatus {
        try await self.contract.com.atproto.admin.updateSubjectStatus(BlueskyContracts2.Com.Atproto.Admin.Request.UpdateSubjectStatus(subject: subject, takedown: takedown, deactivated: deactivated))
    }
}
