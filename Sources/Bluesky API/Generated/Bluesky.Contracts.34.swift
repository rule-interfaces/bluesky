public import Bluesky
public import Bluesky_API_Contracts_2
public import Bluesky_AT_Protocol
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
public import W3C_DID

extension Bluesky.Path.Com.Atproto {
    public struct Server: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Com.Atproto {
    public var server: Bluesky.Path.Com.Atproto.Server { .init(contract: contract) }
}

extension Bluesky.Path.Com.Atproto.Server {
    public func activateAccount() async throws(Bluesky.Failure) { try await self.contract.com.atproto.server.activateAccount() }

    public func checkAccountStatus() async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.CheckAccountStatus { try await self.contract.com.atproto.server.checkAccountStatus() }

    public func confirmEmail(email: String, token: String) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.server.confirmEmail(BlueskyContracts2.Com.Atproto.Server.Request.ConfirmEmail(email: email, token: token))
    }

    public func createAccount(
        handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>,
        email: String? = nil,
        did: Coder::Coder.Text<W3C.DID>? = nil,
        inviteCode: String? = nil,
        verificationCode: String? = nil,
        verificationPhone: String? = nil,
        password: String? = nil,
        recoveryKey: String? = nil,
        plcOp: JSON? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.CreateAccount {
        try await self.contract.com.atproto.server.createAccount(
            BlueskyContracts2.Com.Atproto.Server.Request.CreateAccount(
                handle: handle,
                email: email,
                did: did,
                inviteCode: inviteCode,
                verificationCode: verificationCode,
                verificationPhone: verificationPhone,
                password: password,
                recoveryKey: recoveryKey,
                plcOp: plcOp
            )
        )
    }

    public func createAppPassword(name: String, privileged: Bool? = nil) async throws(Bluesky.Failure) -> Bluesky.ComAtprotoServerCreateAppPasswordAppPassword {
        try await self.contract.com.atproto.server.createAppPassword(BlueskyContracts2.Com.Atproto.Server.Request.CreateAppPassword(name: name, privileged: privileged))
    }

    public func createInviteCode(useCount: Int64, forAccount: Coder::Coder.Text<W3C.DID>? = nil) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.CreateInviteCode {
        try await self.contract.com.atproto.server.createInviteCode(BlueskyContracts2.Com.Atproto.Server.Request.CreateInviteCode(useCount: useCount, forAccount: forAccount))
    }

    public func createInviteCodes(
        codeCount: Int64,
        useCount: Int64,
        forAccounts: [Coder::Coder.Text<W3C.DID>]? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.CreateInviteCodes {
        try await self.contract.com.atproto.server.createInviteCodes(BlueskyContracts2.Com.Atproto.Server.Request.CreateInviteCodes(codeCount: codeCount, useCount: useCount, forAccounts: forAccounts))
    }

    public func createSession(
        identifier: String,
        password: String,
        authFactorToken: String? = nil,
        allowTakendown: Bool? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.CreateSession {
        try await self.contract.com.atproto.server.createSession(
            BlueskyContracts2.Com.Atproto.Server.Request.CreateSession(identifier: identifier, password: password, authFactorToken: authFactorToken, allowTakendown: allowTakendown)
        )
    }

    public func deactivateAccount(deleteAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.server.deactivateAccount(BlueskyContracts2.Com.Atproto.Server.Request.DeactivateAccount(deleteAfter: deleteAfter))
    }

    public func deleteAccount(did: Coder::Coder.Text<W3C.DID>, password: String, token: String) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.server.deleteAccount(BlueskyContracts2.Com.Atproto.Server.Request.DeleteAccount(did: did, password: password, token: token))
    }

    public func deleteSession() async throws(Bluesky.Failure) { try await self.contract.com.atproto.server.deleteSession() }

    public func describeServer() async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.DescribeServer { try await self.contract.com.atproto.server.describeServer() }

    public func getAccountInviteCodes(includeUsed: Bool? = nil, createAvailable: Bool? = nil) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.GetAccountInviteCodes {
        try await self.contract.com.atproto.server.getAccountInviteCodes(
            BlueskyContracts2.Com.Atproto.Server.Request.GetAccountInviteCodesQuery(includeUsed: includeUsed, createAvailable: createAvailable)
        )
    }

    public func getServiceAuth(
        aud: String,
        exp: Int64? = nil,
        lxm: Coder::Coder.Text<Bluesky.ATProtocol.NSID>? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.GetServiceAuth {
        try await self.contract.com.atproto.server.getServiceAuth(BlueskyContracts2.Com.Atproto.Server.Request.GetServiceAuthQuery(aud: aud, exp: exp, lxm: lxm))
    }

    public func getSession() async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.GetSession { try await self.contract.com.atproto.server.getSession() }

    public func listAppPasswords() async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.ListAppPasswords { try await self.contract.com.atproto.server.listAppPasswords() }

    public func refreshSession() async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.RefreshSession { try await self.contract.com.atproto.server.refreshSession() }

    public func requestAccountDelete() async throws(Bluesky.Failure) { try await self.contract.com.atproto.server.requestAccountDelete() }

    public func requestEmailConfirmation() async throws(Bluesky.Failure) { try await self.contract.com.atproto.server.requestEmailConfirmation() }

    public func requestEmailUpdate() async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.RequestEmailUpdate { try await self.contract.com.atproto.server.requestEmailUpdate() }

    public func requestPasswordReset(email: String) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.server.requestPasswordReset(BlueskyContracts2.Com.Atproto.Server.Request.RequestPasswordReset(email: email))
    }

    public func reserveKemKey(did: Coder::Coder.Text<W3C.DID>? = nil) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.ReserveKemKey {
        try await self.contract.com.atproto.server.reserveKemKey(BlueskyContracts2.Com.Atproto.Server.Request.ReserveKemKey(did: did))
    }

    public func reserveSigningKey(did: Coder::Coder.Text<W3C.DID>? = nil) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.ReserveSigningKey {
        try await self.contract.com.atproto.server.reserveSigningKey(BlueskyContracts2.Com.Atproto.Server.Request.ReserveSigningKey(did: did))
    }

    public func resetPassword(token: String, password: String) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.server.resetPassword(BlueskyContracts2.Com.Atproto.Server.Request.ResetPassword(token: token, password: password))
    }

    public func revokeAppPassword(name: String) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.server.revokeAppPassword(BlueskyContracts2.Com.Atproto.Server.Request.RevokeAppPassword(name: name))
    }

    public func updateEmail(email: String, emailAuthFactor: Bool? = nil, token: String? = nil) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.server.updateEmail(BlueskyContracts2.Com.Atproto.Server.Request.UpdateEmail(email: email, emailAuthFactor: emailAuthFactor, token: token))
    }
}
