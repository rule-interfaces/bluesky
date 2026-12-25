public import Byte
public import JSON

extension Bluesky.Path {
    public struct Com: Sendable {
        let contract: Bluesky.API
        public var atproto: Bluesky.Path.Com.Atproto { .init(contract: contract) }

        public struct Atproto: Sendable {
            let contract: Bluesky.API
            public var admin: Bluesky.Path.Com.Atproto.Admin { .init(contract: contract) }
            public var identity: Bluesky.Path.Com.Atproto.Identity { .init(contract: contract) }
            public var label: Bluesky.Path.Com.Atproto.Label { .init(contract: contract) }
            public var lexicon: Bluesky.Path.Com.Atproto.Lexicon { .init(contract: contract) }
            public var managedspace: Bluesky.Path.Com.Atproto.Managedspace { .init(contract: contract) }
            public var memberspace: Bluesky.Path.Com.Atproto.Memberspace { .init(contract: contract) }
            public var moderation: Bluesky.Path.Com.Atproto.Moderation { .init(contract: contract) }
            public var repo: Bluesky.Path.Com.Atproto.Repo { .init(contract: contract) }
            public var server: Bluesky.Path.Com.Atproto.Server { .init(contract: contract) }
            public var space: Bluesky.Path.Com.Atproto.Space { .init(contract: contract) }
            public var sync: Bluesky.Path.Com.Atproto.Sync { .init(contract: contract) }
            public var temp: Bluesky.Path.Com.Atproto.Temp { .init(contract: contract) }

            public struct Admin: Sendable {
                let contract: Bluesky.API
                public func deleteAccount(did: String) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.admin.deleteAccount(Bluesky.API.Com.Atproto.Admin.Request.DeleteAccount(did: did))
                }
                public func disableAccountInvites(account: String, note: String? = nil) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.admin.disableAccountInvites(Bluesky.API.Com.Atproto.Admin.Request.DisableAccountInvites(account: account, note: note))
                }
                public func disableInviteCodes(codes: [String]? = nil, accounts: [String]? = nil) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.admin.disableInviteCodes(Bluesky.API.Com.Atproto.Admin.Request.DisableInviteCodes(codes: codes, accounts: accounts))
                }
                public func enableAccountInvites(account: String, note: String? = nil) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.admin.enableAccountInvites(Bluesky.API.Com.Atproto.Admin.Request.EnableAccountInvites(account: account, note: note))
                }
                public func getAccountInfo(did: String) async throws(Bluesky.Failure) -> Bluesky.ComAtprotoAdminDefsAccountView {
                    try await self.contract.com.atproto.admin.getAccountInfo(Bluesky.API.Com.Atproto.Admin.Request.GetAccountInfoQuery(did: did))
                }
                public func getAccountInfos(dids: [String]) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Admin.Reply.GetAccountInfos {
                    try await self.contract.com.atproto.admin.getAccountInfos(Bluesky.API.Com.Atproto.Admin.Request.GetAccountInfosQuery(dids: dids))
                }
                public func getInviteCodes(sort: String? = nil, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Admin.Reply.GetInviteCodes {
                    try await self.contract.com.atproto.admin.getInviteCodes(Bluesky.API.Com.Atproto.Admin.Request.GetInviteCodesQuery(sort: sort, limit: limit, cursor: cursor))
                }
                public func getSubjectStatus(did: String? = nil, uri: String? = nil, blob: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Admin.Reply.GetSubjectStatus {
                    try await self.contract.com.atproto.admin.getSubjectStatus(Bluesky.API.Com.Atproto.Admin.Request.GetSubjectStatusQuery(did: did, uri: uri, blob: blob))
                }
                public func searchAccounts(email: String? = nil, cursor: String? = nil, limit: Int64? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Admin.Reply.SearchAccounts {
                    try await self.contract.com.atproto.admin.searchAccounts(Bluesky.API.Com.Atproto.Admin.Request.SearchAccountsQuery(email: email, cursor: cursor, limit: limit))
                }
                public func sendEmail(
                    recipientDid: String,
                    content: String,
                    senderDid: String,
                    subject: String? = nil,
                    comment: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Admin.Reply.SendEmail {
                    try await self.contract.com.atproto.admin.sendEmail(
                        Bluesky.API.Com.Atproto.Admin.Request.SendEmail(recipientDid: recipientDid, content: content, senderDid: senderDid, subject: subject, comment: comment)
                    )
                }
                public func updateAccountEmail(account: String, email: String) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.admin.updateAccountEmail(Bluesky.API.Com.Atproto.Admin.Request.UpdateAccountEmail(account: account, email: email))
                }
                public func updateAccountHandle(did: String, handle: String) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.admin.updateAccountHandle(Bluesky.API.Com.Atproto.Admin.Request.UpdateAccountHandle(did: did, handle: handle))
                }
                public func updateAccountPassword(did: String, password: String) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.admin.updateAccountPassword(Bluesky.API.Com.Atproto.Admin.Request.UpdateAccountPassword(did: did, password: password))
                }
                public func updateAccountSigningKey(did: String, signingKey: String) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.admin.updateAccountSigningKey(Bluesky.API.Com.Atproto.Admin.Request.UpdateAccountSigningKey(did: did, signingKey: signingKey))
                }
                public func updateSubjectStatus(
                    subject: Bluesky.API.Com.Atproto.Admin.Request.UpdateSubjectStatus.Subject,
                    takedown: Bluesky.ComAtprotoAdminDefsStatusAttr? = nil,
                    deactivated: Bluesky.ComAtprotoAdminDefsStatusAttr? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Admin.Reply.UpdateSubjectStatus {
                    try await self.contract.com.atproto.admin.updateSubjectStatus(
                        Bluesky.API.Com.Atproto.Admin.Request.UpdateSubjectStatus(subject: subject, takedown: takedown, deactivated: deactivated)
                    )
                }
            }

            public struct Identity: Sendable {
                let contract: Bluesky.API
                public func getRecommendedDidCredentials() async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Identity.Reply.GetRecommendedDidCredentials {
                    try await self.contract.com.atproto.identity.getRecommendedDidCredentials()
                }
                public func refreshIdentity(identifier: String) async throws(Bluesky.Failure) -> Bluesky.ComAtprotoIdentityDefsIdentityInfo {
                    try await self.contract.com.atproto.identity.refreshIdentity(Bluesky.API.Com.Atproto.Identity.Request.RefreshIdentity(identifier: identifier))
                }
                public func requestPlcOperationSignature() async throws(Bluesky.Failure) { try await self.contract.com.atproto.identity.requestPlcOperationSignature() }
                public func resolveDid(did: String) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Identity.Reply.ResolveDid {
                    try await self.contract.com.atproto.identity.resolveDid(Bluesky.API.Com.Atproto.Identity.Request.ResolveDidQuery(did: did))
                }
                public func resolveHandle(handle: String) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Identity.Reply.ResolveHandle {
                    try await self.contract.com.atproto.identity.resolveHandle(Bluesky.API.Com.Atproto.Identity.Request.ResolveHandleQuery(handle: handle))
                }
                public func resolveIdentity(identifier: String) async throws(Bluesky.Failure) -> Bluesky.ComAtprotoIdentityDefsIdentityInfo {
                    try await self.contract.com.atproto.identity.resolveIdentity(Bluesky.API.Com.Atproto.Identity.Request.ResolveIdentityQuery(identifier: identifier))
                }
                public func signPlcOperation(
                    token: String? = nil,
                    rotationKeys: [String]? = nil,
                    alsoKnownAs: [String]? = nil,
                    verificationMethods: JSON? = nil,
                    services: JSON? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Identity.Reply.SignPlcOperation {
                    try await self.contract.com.atproto.identity.signPlcOperation(
                        Bluesky.API.Com.Atproto.Identity.Request.SignPlcOperation(
                            token: token,
                            rotationKeys: rotationKeys,
                            alsoKnownAs: alsoKnownAs,
                            verificationMethods: verificationMethods,
                            services: services
                        )
                    )
                }
                public func submitPlcOperation(operation: JSON) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.identity.submitPlcOperation(Bluesky.API.Com.Atproto.Identity.Request.SubmitPlcOperation(operation: operation))
                }
                public func updateHandle(handle: String) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.identity.updateHandle(Bluesky.API.Com.Atproto.Identity.Request.UpdateHandle(handle: handle))
                }
            }

            public struct Label: Sendable {
                let contract: Bluesky.API
                public func queryLabels(
                    uriPatterns: [String],
                    sources: [String]? = nil,
                    limit: Int64? = nil,
                    cursor: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Label.Reply.QueryLabels {
                    try await self.contract.com.atproto.label.queryLabels(
                        Bluesky.API.Com.Atproto.Label.Request.QueryLabelsQuery(uriPatterns: uriPatterns, sources: sources, limit: limit, cursor: cursor)
                    )
                }
            }

            public struct Lexicon: Sendable {
                let contract: Bluesky.API
                public func resolveLexicon(nsid: String) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Lexicon.Reply.ResolveLexicon {
                    try await self.contract.com.atproto.lexicon.resolveLexicon(Bluesky.API.Com.Atproto.Lexicon.Request.ResolveLexiconQuery(nsid: nsid))
                }
            }

            public struct Managedspace: Sendable {
                let contract: Bluesky.API
                public func checkAccess(space: String, repo: String? = nil, clientId: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Managedspace.Reply.CheckAccess {
                    try await self.contract.com.atproto.managedspace.checkAccess(Bluesky.API.Com.Atproto.Managedspace.Request.CheckAccessQuery(space: space, repo: repo, clientId: clientId))
                }
            }

            public struct Memberspace: Sendable {
                let contract: Bluesky.API
                public func listMembers(space: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Memberspace.Reply.ListMembers {
                    try await self.contract.com.atproto.memberspace.listMembers(Bluesky.API.Com.Atproto.Memberspace.Request.ListMembersQuery(space: space, limit: limit, cursor: cursor))
                }
                public func putMembers(space: String, members: [Bluesky.ComAtprotoMemberspaceDefsMember]) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.memberspace.putMembers(Bluesky.API.Com.Atproto.Memberspace.Request.PutMembers(space: space, members: members))
                }
                public func removeMembers(space: String, dids: [String]) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.memberspace.removeMembers(Bluesky.API.Com.Atproto.Memberspace.Request.RemoveMembers(space: space, dids: dids))
                }
            }

            public struct Moderation: Sendable {
                let contract: Bluesky.API
                public func createReport(
                    reasonType: Bluesky.API.Com.Atproto.Moderation.Request.CreateReport.ReasonType,
                    subject: Bluesky.API.Com.Atproto.Moderation.Request.CreateReport.Subject,
                    reason: String? = nil,
                    modTool: Bluesky.ComAtprotoModerationCreateReportModTool? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Moderation.Reply.CreateReport {
                    try await self.contract.com.atproto.moderation.createReport(
                        Bluesky.API.Com.Atproto.Moderation.Request.CreateReport(reasonType: reasonType, subject: subject, reason: reason, modTool: modTool)
                    )
                }
            }

            public struct Repo: Sendable {
                let contract: Bluesky.API
                public func applyWrites(
                    repo: String,
                    writes: [Bluesky.API.Com.Atproto.Repo.Request.ApplyWrites.Writes],
                    validate: Bool? = nil,
                    swapCommit: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Repo.Reply.ApplyWrites {
                    try await self.contract.com.atproto.repo.applyWrites(Bluesky.API.Com.Atproto.Repo.Request.ApplyWrites(repo: repo, writes: writes, validate: validate, swapCommit: swapCommit))
                }
                public func createRecord(
                    repo: String,
                    collection: String,
                    record: JSON,
                    rkey: String? = nil,
                    validate: Bool? = nil,
                    swapCommit: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Repo.Reply.CreateRecord {
                    try await self.contract.com.atproto.repo.createRecord(
                        Bluesky.API.Com.Atproto.Repo.Request.CreateRecord(repo: repo, collection: collection, record: record, rkey: rkey, validate: validate, swapCommit: swapCommit)
                    )
                }
                public func deleteRecord(
                    repo: String,
                    collection: String,
                    rkey: String,
                    swapRecord: String? = nil,
                    swapCommit: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Repo.Reply.DeleteRecord {
                    try await self.contract.com.atproto.repo.deleteRecord(
                        Bluesky.API.Com.Atproto.Repo.Request.DeleteRecord(repo: repo, collection: collection, rkey: rkey, swapRecord: swapRecord, swapCommit: swapCommit)
                    )
                }
                public func describeRepo(repo: String) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Repo.Reply.DescribeRepo {
                    try await self.contract.com.atproto.repo.describeRepo(Bluesky.API.Com.Atproto.Repo.Request.DescribeRepoQuery(repo: repo))
                }
                public func getRecord(repo: String, collection: String, rkey: String, cid: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Repo.Reply.GetRecord {
                    try await self.contract.com.atproto.repo.getRecord(Bluesky.API.Com.Atproto.Repo.Request.GetRecordQuery(repo: repo, collection: collection, rkey: rkey, cid: cid))
                }
                public func importRepo(_ request: [Byte]) async throws(Bluesky.Failure) { try await self.contract.com.atproto.repo.importRepo(request) }
                public func listMissingBlobs(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Repo.Reply.ListMissingBlobs {
                    try await self.contract.com.atproto.repo.listMissingBlobs(Bluesky.API.Com.Atproto.Repo.Request.ListMissingBlobsQuery(limit: limit, cursor: cursor))
                }
                public func listRecords(
                    repo: String,
                    collection: String,
                    limit: Int64? = nil,
                    cursor: String? = nil,
                    reverse: Bool? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Repo.Reply.ListRecords {
                    try await self.contract.com.atproto.repo.listRecords(
                        Bluesky.API.Com.Atproto.Repo.Request.ListRecordsQuery(repo: repo, collection: collection, limit: limit, cursor: cursor, reverse: reverse)
                    )
                }
                public func putRecord(
                    repo: String,
                    collection: String,
                    rkey: String,
                    record: JSON,
                    validate: Bool? = nil,
                    swapRecord: String? = nil,
                    swapCommit: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Repo.Reply.PutRecord {
                    try await self.contract.com.atproto.repo.putRecord(
                        Bluesky.API.Com.Atproto.Repo.Request.PutRecord(
                            repo: repo,
                            collection: collection,
                            rkey: rkey,
                            record: record,
                            validate: validate,
                            swapRecord: swapRecord,
                            swapCommit: swapCommit
                        )
                    )
                }
                public func uploadBlob(_ request: [Byte]) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Repo.Reply.UploadBlob {
                    try await self.contract.com.atproto.repo.uploadBlob(request)
                }
            }

            public struct Server: Sendable {
                let contract: Bluesky.API
                public func activateAccount() async throws(Bluesky.Failure) { try await self.contract.com.atproto.server.activateAccount() }
                public func checkAccountStatus() async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Server.Reply.CheckAccountStatus {
                    try await self.contract.com.atproto.server.checkAccountStatus()
                }
                public func confirmEmail(email: String, token: String) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.server.confirmEmail(Bluesky.API.Com.Atproto.Server.Request.ConfirmEmail(email: email, token: token))
                }
                public func createAccount(
                    handle: String,
                    email: String? = nil,
                    did: String? = nil,
                    inviteCode: String? = nil,
                    verificationCode: String? = nil,
                    verificationPhone: String? = nil,
                    password: String? = nil,
                    recoveryKey: String? = nil,
                    plcOp: JSON? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Server.Reply.CreateAccount {
                    try await self.contract.com.atproto.server.createAccount(
                        Bluesky.API.Com.Atproto.Server.Request.CreateAccount(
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
                    try await self.contract.com.atproto.server.createAppPassword(Bluesky.API.Com.Atproto.Server.Request.CreateAppPassword(name: name, privileged: privileged))
                }
                public func createInviteCode(useCount: Int64, forAccount: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Server.Reply.CreateInviteCode {
                    try await self.contract.com.atproto.server.createInviteCode(Bluesky.API.Com.Atproto.Server.Request.CreateInviteCode(useCount: useCount, forAccount: forAccount))
                }
                public func createInviteCodes(codeCount: Int64, useCount: Int64, forAccounts: [String]? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Server.Reply.CreateInviteCodes {
                    try await self.contract.com.atproto.server.createInviteCodes(
                        Bluesky.API.Com.Atproto.Server.Request.CreateInviteCodes(codeCount: codeCount, useCount: useCount, forAccounts: forAccounts)
                    )
                }
                public func createSession(
                    identifier: String,
                    password: String,
                    authFactorToken: String? = nil,
                    allowTakendown: Bool? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Server.Reply.CreateSession {
                    try await self.contract.com.atproto.server.createSession(
                        Bluesky.API.Com.Atproto.Server.Request.CreateSession(identifier: identifier, password: password, authFactorToken: authFactorToken, allowTakendown: allowTakendown)
                    )
                }
                public func deactivateAccount(deleteAfter: String? = nil) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.server.deactivateAccount(Bluesky.API.Com.Atproto.Server.Request.DeactivateAccount(deleteAfter: deleteAfter))
                }
                public func deleteAccount(did: String, password: String, token: String) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.server.deleteAccount(Bluesky.API.Com.Atproto.Server.Request.DeleteAccount(did: did, password: password, token: token))
                }
                public func deleteSession() async throws(Bluesky.Failure) { try await self.contract.com.atproto.server.deleteSession() }
                public func describeServer() async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Server.Reply.DescribeServer { try await self.contract.com.atproto.server.describeServer() }
                public func getAccountInviteCodes(includeUsed: Bool? = nil, createAvailable: Bool? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Server.Reply.GetAccountInviteCodes {
                    try await self.contract.com.atproto.server.getAccountInviteCodes(
                        Bluesky.API.Com.Atproto.Server.Request.GetAccountInviteCodesQuery(includeUsed: includeUsed, createAvailable: createAvailable)
                    )
                }
                public func getServiceAuth(aud: String, exp: Int64? = nil, lxm: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Server.Reply.GetServiceAuth {
                    try await self.contract.com.atproto.server.getServiceAuth(Bluesky.API.Com.Atproto.Server.Request.GetServiceAuthQuery(aud: aud, exp: exp, lxm: lxm))
                }
                public func getSession() async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Server.Reply.GetSession { try await self.contract.com.atproto.server.getSession() }
                public func listAppPasswords() async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Server.Reply.ListAppPasswords { try await self.contract.com.atproto.server.listAppPasswords() }
                public func refreshSession() async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Server.Reply.RefreshSession { try await self.contract.com.atproto.server.refreshSession() }
                public func requestAccountDelete() async throws(Bluesky.Failure) { try await self.contract.com.atproto.server.requestAccountDelete() }
                public func requestEmailConfirmation() async throws(Bluesky.Failure) { try await self.contract.com.atproto.server.requestEmailConfirmation() }
                public func requestEmailUpdate() async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Server.Reply.RequestEmailUpdate {
                    try await self.contract.com.atproto.server.requestEmailUpdate()
                }
                public func requestPasswordReset(email: String) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.server.requestPasswordReset(Bluesky.API.Com.Atproto.Server.Request.RequestPasswordReset(email: email))
                }
                public func reserveKemKey(did: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Server.Reply.ReserveKemKey {
                    try await self.contract.com.atproto.server.reserveKemKey(Bluesky.API.Com.Atproto.Server.Request.ReserveKemKey(did: did))
                }
                public func reserveSigningKey(did: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Server.Reply.ReserveSigningKey {
                    try await self.contract.com.atproto.server.reserveSigningKey(Bluesky.API.Com.Atproto.Server.Request.ReserveSigningKey(did: did))
                }
                public func resetPassword(token: String, password: String) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.server.resetPassword(Bluesky.API.Com.Atproto.Server.Request.ResetPassword(token: token, password: password))
                }
                public func revokeAppPassword(name: String) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.server.revokeAppPassword(Bluesky.API.Com.Atproto.Server.Request.RevokeAppPassword(name: name))
                }
                public func updateEmail(email: String, emailAuthFactor: Bool? = nil, token: String? = nil) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.server.updateEmail(Bluesky.API.Com.Atproto.Server.Request.UpdateEmail(email: email, emailAuthFactor: emailAuthFactor, token: token))
                }
            }

            public struct Space: Sendable {
                let contract: Bluesky.API
                public func applyWrites(
                    space: String,
                    repo: String,
                    writes: [Bluesky.API.Com.Atproto.Space.Request.ApplyWrites.Writes],
                    validate: Bool? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.ApplyWrites {
                    try await self.contract.com.atproto.space.applyWrites(Bluesky.API.Com.Atproto.Space.Request.ApplyWrites(space: space, repo: repo, writes: writes, validate: validate))
                }
                public func authorizeSpaceSync(
                    space: String,
                    credentialKey: String,
                    delegationToken: String? = nil,
                    clientAttestation: String? = nil,
                    notify: Bluesky.ComAtprotoSpaceAuthorizeSpaceSyncNotify? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.AuthorizeSpaceSync {
                    try await self.contract.com.atproto.space.authorizeSpaceSync(
                        Bluesky.API.Com.Atproto.Space.Request.AuthorizeSpaceSync(
                            space: space,
                            credentialKey: credentialKey,
                            delegationToken: delegationToken,
                            clientAttestation: clientAttestation,
                            notify: notify
                        )
                    )
                }
                public func clearRecords(space: String, repo: String) async throws(Bluesky.Failure) -> JSON {
                    try await self.contract.com.atproto.space.clearRecords(Bluesky.API.Com.Atproto.Space.Request.ClearRecords(space: space, repo: repo))
                }
                public func confirmRegistration(space: String, token: String, challenge: String) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.ConfirmRegistration {
                    try await self.contract.com.atproto.space.confirmRegistration(Bluesky.API.Com.Atproto.Space.Request.ConfirmRegistration(space: space, token: token, challenge: challenge))
                }
                public func createRecord(
                    space: String,
                    repo: String,
                    collection: String,
                    record: JSON,
                    rkey: String? = nil,
                    validate: Bool? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.CreateRecord {
                    try await self.contract.com.atproto.space.createRecord(
                        Bluesky.API.Com.Atproto.Space.Request.CreateRecord(space: space, repo: repo, collection: collection, record: record, rkey: rkey, validate: validate)
                    )
                }
                public func createSpace(
                    spaceType: String,
                    policy: Bluesky.API.Com.Atproto.Space.Request.CreateSpace.Policy,
                    skey: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.CreateSpace {
                    try await self.contract.com.atproto.space.createSpace(Bluesky.API.Com.Atproto.Space.Request.CreateSpace(spaceType: spaceType, policy: policy, skey: skey))
                }
                public func deleteRecord(space: String, repo: String, collection: String, rkey: String) async throws(Bluesky.Failure) -> JSON {
                    try await self.contract.com.atproto.space.deleteRecord(Bluesky.API.Com.Atproto.Space.Request.DeleteRecord(space: space, repo: repo, collection: collection, rkey: rkey))
                }
                public func deleteSpace(space: String) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.space.deleteSpace(Bluesky.API.Com.Atproto.Space.Request.DeleteSpace(space: space))
                }
                public func exportSpaceMeta(space: String) async throws(Bluesky.Failure) -> [Byte] {
                    try await self.contract.com.atproto.space.exportSpaceMeta(Bluesky.API.Com.Atproto.Space.Request.ExportSpaceMetaQuery(space: space))
                }
                public func getBlob(space: String, repo: String, cid: String) async throws(Bluesky.Failure) -> [Byte] {
                    try await self.contract.com.atproto.space.getBlob(Bluesky.API.Com.Atproto.Space.Request.GetBlobQuery(space: space, repo: repo, cid: cid))
                }
                public func getDelegationToken(space: String) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.GetDelegationToken {
                    try await self.contract.com.atproto.space.getDelegationToken(Bluesky.API.Com.Atproto.Space.Request.GetDelegationTokenQuery(space: space))
                }
                public func getLatestCommit(space: String, repo: String) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.GetLatestCommit {
                    try await self.contract.com.atproto.space.getLatestCommit(Bluesky.API.Com.Atproto.Space.Request.GetLatestCommitQuery(space: space, repo: repo))
                }
                public func getRecord(space: String, repo: String, collection: String, rkey: String) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.GetRecord {
                    try await self.contract.com.atproto.space.getRecord(Bluesky.API.Com.Atproto.Space.Request.GetRecordQuery(space: space, repo: repo, collection: collection, rkey: rkey))
                }
                public func getRepo(space: String, repo: String) async throws(Bluesky.Failure) -> [Byte] {
                    try await self.contract.com.atproto.space.getRepo(Bluesky.API.Com.Atproto.Space.Request.GetRepoQuery(space: space, repo: repo))
                }
                public func getSpace(space: String) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.GetSpace {
                    try await self.contract.com.atproto.space.getSpace(Bluesky.API.Com.Atproto.Space.Request.GetSpaceQuery(space: space))
                }
                public func importRepo(_ request: [Byte]) async throws(Bluesky.Failure) { try await self.contract.com.atproto.space.importRepo(request) }
                public func importSpaceMeta(_ request: [Byte]) async throws(Bluesky.Failure) { try await self.contract.com.atproto.space.importSpaceMeta(request) }
                public func listBlobs(space: String, repo: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.ListBlobs {
                    try await self.contract.com.atproto.space.listBlobs(Bluesky.API.Com.Atproto.Space.Request.ListBlobsQuery(space: space, repo: repo, limit: limit, cursor: cursor))
                }
                public func listRecords(
                    space: String,
                    repo: String,
                    collection: String? = nil,
                    limit: Int64? = nil,
                    cursor: String? = nil,
                    excludeValues: Bool? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.ListRecords {
                    try await self.contract.com.atproto.space.listRecords(
                        Bluesky.API.Com.Atproto.Space.Request.ListRecordsQuery(space: space, repo: repo, collection: collection, limit: limit, cursor: cursor, excludeValues: excludeValues)
                    )
                }
                public func listRepoOps(
                    space: String,
                    repo: String,
                    since: String? = nil,
                    limit: Int64? = nil,
                    cursor: String? = nil,
                    excludeValues: Bool? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.ListRepoOps {
                    try await self.contract.com.atproto.space.listRepoOps(
                        Bluesky.API.Com.Atproto.Space.Request.ListRepoOpsQuery(space: space, repo: repo, since: since, limit: limit, cursor: cursor, excludeValues: excludeValues)
                    )
                }
                public func listSpaces(
                    spaceDid: String? = nil,
                    spaceType: String? = nil,
                    limit: Int64? = nil,
                    cursor: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.ListSpaces {
                    try await self.contract.com.atproto.space.listSpaces(Bluesky.API.Com.Atproto.Space.Request.ListSpacesQuery(spaceDid: spaceDid, spaceType: spaceType, limit: limit, cursor: cursor))
                }
                public func listWriters(space: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.ListWriters {
                    try await self.contract.com.atproto.space.listWriters(Bluesky.API.Com.Atproto.Space.Request.ListWritersQuery(space: space, limit: limit, cursor: cursor))
                }
                public func notifyCredentialsRevoked(space: String, credentials: [String]) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.space.notifyCredentialsRevoked(Bluesky.API.Com.Atproto.Space.Request.NotifyCredentialsRevoked(space: space, credentials: credentials))
                }
                public func notifyRepoUpdate(space: String, repo: String, repoRev: String, data: Bluesky.API.Com.Atproto.Space.Request.NotifyRepoUpdate.Data) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.space.notifyRepoUpdate(Bluesky.API.Com.Atproto.Space.Request.NotifyRepoUpdate(space: space, repo: repo, repoRev: repoRev, data: data))
                }
                public func notifySpaceUpdate(space: String, token: String, update: Bluesky.API.Com.Atproto.Space.Request.NotifySpaceUpdate.Update) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.space.notifySpaceUpdate(Bluesky.API.Com.Atproto.Space.Request.NotifySpaceUpdate(space: space, token: token, update: update))
                }
                public func putRecord(
                    space: String,
                    repo: String,
                    collection: String,
                    rkey: String,
                    record: JSON,
                    validate: Bool? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Space.Reply.PutRecord {
                    try await self.contract.com.atproto.space.putRecord(
                        Bluesky.API.Com.Atproto.Space.Request.PutRecord(space: space, repo: repo, collection: collection, rkey: rkey, record: record, validate: validate)
                    )
                }
                public func removeWriter(space: String, repo: String) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.space.removeWriter(Bluesky.API.Com.Atproto.Space.Request.RemoveWriter(space: space, repo: repo))
                }
                public func updateSpace(space: String, policy: Bluesky.API.Com.Atproto.Space.Request.UpdateSpace.Policy) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.space.updateSpace(Bluesky.API.Com.Atproto.Space.Request.UpdateSpace(space: space, policy: policy))
                }
            }

            public struct Sync: Sendable {
                let contract: Bluesky.API
                public func getBlob(did: String, cid: String) async throws(Bluesky.Failure) -> [Byte] {
                    try await self.contract.com.atproto.sync.getBlob(Bluesky.API.Com.Atproto.Sync.Request.GetBlobQuery(did: did, cid: cid))
                }
                public func getBlocks(did: String, cids: [String]) async throws(Bluesky.Failure) -> [Byte] {
                    try await self.contract.com.atproto.sync.getBlocks(Bluesky.API.Com.Atproto.Sync.Request.GetBlocksQuery(did: did, cids: cids))
                }
                public func getCheckout(did: String) async throws(Bluesky.Failure) -> [Byte] {
                    try await self.contract.com.atproto.sync.getCheckout(Bluesky.API.Com.Atproto.Sync.Request.GetCheckoutQuery(did: did))
                }
                public func getHead(did: String) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Sync.Reply.GetHead {
                    try await self.contract.com.atproto.sync.getHead(Bluesky.API.Com.Atproto.Sync.Request.GetHeadQuery(did: did))
                }
                public func getHostStatus(hostname: String) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Sync.Reply.GetHostStatus {
                    try await self.contract.com.atproto.sync.getHostStatus(Bluesky.API.Com.Atproto.Sync.Request.GetHostStatusQuery(hostname: hostname))
                }
                public func getLatestCommit(did: String) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Sync.Reply.GetLatestCommit {
                    try await self.contract.com.atproto.sync.getLatestCommit(Bluesky.API.Com.Atproto.Sync.Request.GetLatestCommitQuery(did: did))
                }
                public func getRecord(did: String, collection: String, rkey: String) async throws(Bluesky.Failure) -> [Byte] {
                    try await self.contract.com.atproto.sync.getRecord(Bluesky.API.Com.Atproto.Sync.Request.GetRecordQuery(did: did, collection: collection, rkey: rkey))
                }
                public func getRepo(did: String, since: String? = nil) async throws(Bluesky.Failure) -> [Byte] {
                    try await self.contract.com.atproto.sync.getRepo(Bluesky.API.Com.Atproto.Sync.Request.GetRepoQuery(did: did, since: since))
                }
                public func getRepoStatus(did: String) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Sync.Reply.GetRepoStatus {
                    try await self.contract.com.atproto.sync.getRepoStatus(Bluesky.API.Com.Atproto.Sync.Request.GetRepoStatusQuery(did: did))
                }
                public func listBlobs(did: String, since: String? = nil, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Sync.Reply.ListBlobs {
                    try await self.contract.com.atproto.sync.listBlobs(Bluesky.API.Com.Atproto.Sync.Request.ListBlobsQuery(did: did, since: since, limit: limit, cursor: cursor))
                }
                public func listHosts(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Sync.Reply.ListHosts {
                    try await self.contract.com.atproto.sync.listHosts(Bluesky.API.Com.Atproto.Sync.Request.ListHostsQuery(limit: limit, cursor: cursor))
                }
                public func listRepos(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Sync.Reply.ListRepos {
                    try await self.contract.com.atproto.sync.listRepos(Bluesky.API.Com.Atproto.Sync.Request.ListReposQuery(limit: limit, cursor: cursor))
                }
                public func listReposByCollection(
                    collection: String,
                    limit: Int64? = nil,
                    cursor: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Sync.Reply.ListReposByCollection {
                    try await self.contract.com.atproto.sync.listReposByCollection(
                        Bluesky.API.Com.Atproto.Sync.Request.ListReposByCollectionQuery(collection: collection, limit: limit, cursor: cursor)
                    )
                }
                public func notifyOfUpdate(hostname: String) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.sync.notifyOfUpdate(Bluesky.API.Com.Atproto.Sync.Request.NotifyOfUpdate(hostname: hostname))
                }
                public func requestCrawl(hostname: String) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.sync.requestCrawl(Bluesky.API.Com.Atproto.Sync.Request.RequestCrawl(hostname: hostname))
                }
            }

            public struct Temp: Sendable {
                let contract: Bluesky.API
                public func addReservedHandle(handle: String) async throws(Bluesky.Failure) -> JSON {
                    try await self.contract.com.atproto.temp.addReservedHandle(Bluesky.API.Com.Atproto.Temp.Request.AddReservedHandle(handle: handle))
                }
                public func checkHandleAvailability(
                    handle: String,
                    email: String? = nil,
                    birthDate: String? = nil
                ) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Temp.Reply.CheckHandleAvailability {
                    try await self.contract.com.atproto.temp.checkHandleAvailability(
                        Bluesky.API.Com.Atproto.Temp.Request.CheckHandleAvailabilityQuery(handle: handle, email: email, birthDate: birthDate)
                    )
                }
                public func checkSignupQueue() async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Temp.Reply.CheckSignupQueue { try await self.contract.com.atproto.temp.checkSignupQueue() }
                public func dereferenceScope(scope: String) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Temp.Reply.DereferenceScope {
                    try await self.contract.com.atproto.temp.dereferenceScope(Bluesky.API.Com.Atproto.Temp.Request.DereferenceScopeQuery(scope: scope))
                }
                public func fetchLabels(since: Int64? = nil, limit: Int64? = nil) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Temp.Reply.FetchLabels {
                    try await self.contract.com.atproto.temp.fetchLabels(Bluesky.API.Com.Atproto.Temp.Request.FetchLabelsQuery(since: since, limit: limit))
                }
                public func requestPhoneVerification(phoneNumber: String) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.temp.requestPhoneVerification(Bluesky.API.Com.Atproto.Temp.Request.RequestPhoneVerification(phoneNumber: phoneNumber))
                }
                public func revokeAccountCredentials(account: String) async throws(Bluesky.Failure) {
                    try await self.contract.com.atproto.temp.revokeAccountCredentials(Bluesky.API.Com.Atproto.Temp.Request.RevokeAccountCredentials(account: account))
                }
            }
        }
    }
}
