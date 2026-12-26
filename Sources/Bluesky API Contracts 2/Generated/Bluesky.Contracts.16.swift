public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_Form
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import W3C_DID
import W3C_DID_Form
import W3C_DID_JSON

extension BlueskyContracts2.Com.Atproto {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Server: Server.Interface, Sendable {
        public protocol Interface {
            func activateAccount() async throws(Bluesky.Failure)
            func checkAccountStatus() async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.CheckAccountStatus
            func confirmEmail(_ request: BlueskyContracts2.Com.Atproto.Server.Request.ConfirmEmail) async throws(Bluesky.Failure)
            func createAccount(_ request: BlueskyContracts2.Com.Atproto.Server.Request.CreateAccount) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.CreateAccount
            func createAppPassword(_ request: BlueskyContracts2.Com.Atproto.Server.Request.CreateAppPassword) async throws(Bluesky.Failure) -> Bluesky.ComAtprotoServerCreateAppPasswordAppPassword
            func createInviteCode(_ request: BlueskyContracts2.Com.Atproto.Server.Request.CreateInviteCode) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.CreateInviteCode
            func createInviteCodes(
                _ request: BlueskyContracts2.Com.Atproto.Server.Request.CreateInviteCodes
            ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.CreateInviteCodes
            func createSession(_ request: BlueskyContracts2.Com.Atproto.Server.Request.CreateSession) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.CreateSession
            func deactivateAccount(_ request: BlueskyContracts2.Com.Atproto.Server.Request.DeactivateAccount) async throws(Bluesky.Failure)
            func deleteAccount(_ request: BlueskyContracts2.Com.Atproto.Server.Request.DeleteAccount) async throws(Bluesky.Failure)
            func deleteSession() async throws(Bluesky.Failure)
            func describeServer() async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.DescribeServer
            func getAccountInviteCodes(
                _ query: BlueskyContracts2.Com.Atproto.Server.Request.GetAccountInviteCodesQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.GetAccountInviteCodes
            func getServiceAuth(_ query: BlueskyContracts2.Com.Atproto.Server.Request.GetServiceAuthQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.GetServiceAuth
            func getSession() async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.GetSession
            func listAppPasswords() async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.ListAppPasswords
            func refreshSession() async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.RefreshSession
            func requestAccountDelete() async throws(Bluesky.Failure)
            func requestEmailConfirmation() async throws(Bluesky.Failure)
            func requestEmailUpdate() async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.RequestEmailUpdate
            func requestPasswordReset(_ request: BlueskyContracts2.Com.Atproto.Server.Request.RequestPasswordReset) async throws(Bluesky.Failure)
            func reserveKemKey(_ request: BlueskyContracts2.Com.Atproto.Server.Request.ReserveKemKey) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.ReserveKemKey
            func reserveSigningKey(
                _ request: BlueskyContracts2.Com.Atproto.Server.Request.ReserveSigningKey
            ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Server.Reply.ReserveSigningKey
            func resetPassword(_ request: BlueskyContracts2.Com.Atproto.Server.Request.ResetPassword) async throws(Bluesky.Failure)
            func revokeAppPassword(_ request: BlueskyContracts2.Com.Atproto.Server.Request.RevokeAppPassword) async throws(Bluesky.Failure)
            func updateEmail(_ request: BlueskyContracts2.Com.Atproto.Server.Request.UpdateEmail) async throws(Bluesky.Failure)
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server: HTTP.Interface {}

extension BlueskyContracts2.Com.Atproto.Server.ActivateAccount: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.server.activateAccount"
    }
}

extension BlueskyContracts2.Com.Atproto.Server.CheckAccountStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.server.checkAccountStatus"
    }
}

extension BlueskyContracts2.Com.Atproto.Server.ConfirmEmail: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.server.confirmEmail"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Server.Request.ConfirmEmail.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Server.CreateAccount: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.server.createAccount"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Server.Request.CreateAccount.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Server.CreateAppPassword: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.server.createAppPassword"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Server.Request.CreateAppPassword.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Server.CreateInviteCode: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.server.createInviteCode"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Server.Request.CreateInviteCode.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Server.CreateInviteCodes: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.server.createInviteCodes"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Server.Request.CreateInviteCodes.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Server.CreateSession: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.server.createSession"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Server.Request.CreateSession.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Server.DeactivateAccount: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.server.deactivateAccount"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Server.Request.DeactivateAccount.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Server.DeleteAccount: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.server.deleteAccount"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Server.Request.DeleteAccount.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Server.DeleteSession: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.server.deleteSession"
    }
}

extension BlueskyContracts2.Com.Atproto.Server.DescribeServer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.server.describeServer"
    }
}

extension BlueskyContracts2.Com.Atproto.Server.GetAccountInviteCodes: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.server.getAccountInviteCodes"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Server.Request.GetAccountInviteCodesQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Server.GetServiceAuth: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.server.getServiceAuth"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Server.Request.GetServiceAuthQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Server.GetSession: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.server.getSession"
    }
}

extension BlueskyContracts2.Com.Atproto.Server.ListAppPasswords: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.server.listAppPasswords"
    }
}

extension BlueskyContracts2.Com.Atproto.Server.RefreshSession: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.server.refreshSession"
    }
}

extension BlueskyContracts2.Com.Atproto.Server.RequestAccountDelete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.server.requestAccountDelete"
    }
}

extension BlueskyContracts2.Com.Atproto.Server.RequestEmailConfirmation: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.server.requestEmailConfirmation"
    }
}

extension BlueskyContracts2.Com.Atproto.Server.RequestEmailUpdate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.server.requestEmailUpdate"
    }
}

extension BlueskyContracts2.Com.Atproto.Server.RequestPasswordReset: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.server.requestPasswordReset"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Server.Request.RequestPasswordReset.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Server.ReserveKemKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.server.reserveKemKey"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Server.Request.ReserveKemKey.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Server.ReserveSigningKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.server.reserveSigningKey"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Server.Request.ReserveSigningKey.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Server.ResetPassword: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.server.resetPassword"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Server.Request.ResetPassword.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Server.RevokeAppPassword: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.server.revokeAppPassword"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Server.Request.RevokeAppPassword.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Server.UpdateEmail: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.server.updateEmail"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Server.Request.UpdateEmail.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Server {
    public enum Request {}
}

extension BlueskyContracts2.Com.Atproto.Server.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfirmEmail: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var token: String

        public init(email: String, token: String) {
            self.email = email
            self.token = token
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAccount: Hashable, Sendable, JSON.Coded {
        public var handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>
        public var email: String?
        public var did: Coder::Coder.Text<W3C.DID>?
        @Named("inviteCode")
        public var inviteCode: String?
        @Named("verificationCode")
        public var verificationCode: String?
        @Named("verificationPhone")
        public var verificationPhone: String?
        public var password: String?
        @Named("recoveryKey")
        public var recoveryKey: String?
        @Named("plcOp")
        public var plcOp: JSON?

        public init(
            handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>,
            email: String? = nil,
            did: Coder::Coder.Text<W3C.DID>? = nil,
            inviteCode: String? = nil,
            verificationCode: String? = nil,
            verificationPhone: String? = nil,
            password: String? = nil,
            recoveryKey: String? = nil,
            plcOp: JSON? = nil
        ) {
            self.handle = handle
            self.email = email
            self.did = did
            self.inviteCode = inviteCode
            self.verificationCode = verificationCode
            self.verificationPhone = verificationPhone
            self.password = password
            self.recoveryKey = recoveryKey
            self.plcOp = plcOp
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAppPassword: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var privileged: Bool?

        public init(name: String, privileged: Bool? = nil) {
            self.name = name
            self.privileged = privileged
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateInviteCode: Hashable, Sendable, JSON.Coded {
        @Named("useCount")
        public var useCount: Int64
        @Named("forAccount")
        public var forAccount: Coder::Coder.Text<W3C.DID>?

        public init(useCount: Int64, forAccount: Coder::Coder.Text<W3C.DID>? = nil) {
            self.useCount = useCount
            self.forAccount = forAccount
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateInviteCodes: Hashable, Sendable, JSON.Coded {
        @Named("codeCount")
        public var codeCount: Int64
        @Named("useCount")
        public var useCount: Int64
        @Named("forAccounts")
        public var forAccounts: [Coder::Coder.Text<W3C.DID>]?

        public init(codeCount: Int64, useCount: Int64, forAccounts: [Coder::Coder.Text<W3C.DID>]? = nil) {
            self.codeCount = codeCount
            self.useCount = useCount
            self.forAccounts = forAccounts
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSession: Hashable, Sendable, JSON.Coded {
        public var identifier: String
        public var password: String
        @Named("authFactorToken")
        public var authFactorToken: String?
        @Named("allowTakendown")
        public var allowTakendown: Bool?

        public init(identifier: String, password: String, authFactorToken: String? = nil, allowTakendown: Bool? = nil) {
            self.identifier = identifier
            self.password = password
            self.authFactorToken = authFactorToken
            self.allowTakendown = allowTakendown
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeactivateAccount: Hashable, Sendable, JSON.Coded {
        @Named("deleteAfter")
        public var deleteAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(deleteAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.deleteAfter = deleteAfter
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccount: Hashable, Sendable, JSON.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        public var password: String
        public var token: String

        public init(did: Coder::Coder.Text<W3C.DID>, password: String, token: String) {
            self.did = did
            self.password = password
            self.token = token
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountInviteCodesQuery: Hashable, Sendable, Form.Coded {
        @Named("includeUsed")
        public var includeUsed: Bool?
        @Named("createAvailable")
        public var createAvailable: Bool?

        public init(includeUsed: Bool? = nil, createAvailable: Bool? = nil) {
            self.includeUsed = includeUsed
            self.createAvailable = createAvailable
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetServiceAuthQuery: Hashable, Sendable, Form.Coded {
        public var aud: String
        public var exp: Int64?
        public var lxm: Coder::Coder.Text<Bluesky.ATProtocol.NSID>?

        public init(aud: String, exp: Int64? = nil, lxm: Coder::Coder.Text<Bluesky.ATProtocol.NSID>? = nil) {
            self.aud = aud
            self.exp = exp
            self.lxm = lxm
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestPasswordReset: Hashable, Sendable, JSON.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReserveKemKey: Hashable, Sendable, JSON.Coded {
        public var did: Coder::Coder.Text<W3C.DID>?

        public init(did: Coder::Coder.Text<W3C.DID>? = nil) {
            self.did = did
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReserveSigningKey: Hashable, Sendable, JSON.Coded {
        public var did: Coder::Coder.Text<W3C.DID>?

        public init(did: Coder::Coder.Text<W3C.DID>? = nil) {
            self.did = did
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResetPassword: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var password: String

        public init(token: String, password: String) {
            self.token = token
            self.password = password
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokeAppPassword: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateEmail: Hashable, Sendable, JSON.Coded {
        public var email: String
        @Named("emailAuthFactor")
        public var emailAuthFactor: Bool?
        public var token: String?

        public init(email: String, emailAuthFactor: Bool? = nil, token: String? = nil) {
            self.email = email
            self.emailAuthFactor = emailAuthFactor
            self.token = token
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server {
    public enum Reply {}
}

extension BlueskyContracts2.Com.Atproto.Server.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckAccountStatus: Hashable, Sendable, JSON.Coded {
        public var activated: Bool
        @Named("validDid")
        public var validDid: Bool
        @Named("repoCommit")
        public var repoCommit: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        @Named("repoRev")
        public var repoRev: String
        @Named("repoBlocks")
        public var repoBlocks: Int64
        @Named("indexedRecords")
        public var indexedRecords: Int64
        @Named("privateStateValues")
        public var privateStateValues: Int64
        @Named("expectedBlobs")
        public var expectedBlobs: Int64
        @Named("importedBlobs")
        public var importedBlobs: Int64

        public init(
            activated: Bool,
            validDid: Bool,
            repoCommit: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            repoRev: String,
            repoBlocks: Int64,
            indexedRecords: Int64,
            privateStateValues: Int64,
            expectedBlobs: Int64,
            importedBlobs: Int64
        ) {
            self.activated = activated
            self.validDid = validDid
            self.repoCommit = repoCommit
            self.repoRev = repoRev
            self.repoBlocks = repoBlocks
            self.indexedRecords = indexedRecords
            self.privateStateValues = privateStateValues
            self.expectedBlobs = expectedBlobs
            self.importedBlobs = importedBlobs
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAccount: Hashable, Sendable, JSON.Coded {
        @Named("accessJwt")
        public var accessJwt: String
        @Named("refreshJwt")
        public var refreshJwt: String
        public var handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>
        public var did: Coder::Coder.Text<W3C.DID>
        @Named("didDoc")
        public var didDoc: JSON?

        public init(accessJwt: String, refreshJwt: String, handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>, did: Coder::Coder.Text<W3C.DID>, didDoc: JSON? = nil) {
            self.accessJwt = accessJwt
            self.refreshJwt = refreshJwt
            self.handle = handle
            self.did = did
            self.didDoc = didDoc
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateInviteCode: Hashable, Sendable, JSON.Coded {
        public var code: String

        public init(code: String) {
            self.code = code
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateInviteCodes: Hashable, Sendable, JSON.Coded {
        public var codes: [Bluesky.ComAtprotoServerCreateInviteCodesAccountCodes]

        public init(codes: [Bluesky.ComAtprotoServerCreateInviteCodesAccountCodes]) {
            self.codes = codes
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSession: Hashable, Sendable, JSON.Coded {
        @Named("accessJwt")
        public var accessJwt: String
        @Named("refreshJwt")
        public var refreshJwt: String
        public var handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>
        public var did: Coder::Coder.Text<W3C.DID>
        @Named("didDoc")
        public var didDoc: JSON?
        public var email: String?
        @Named("emailConfirmed")
        public var emailConfirmed: Bool?
        @Named("emailAuthFactor")
        public var emailAuthFactor: Bool?
        public var active: Bool?
        public var status: BlueskyContracts2.Com.Atproto.Server.Reply.CreateSession.Status?

        public init(
            accessJwt: String,
            refreshJwt: String,
            handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>,
            did: Coder::Coder.Text<W3C.DID>,
            didDoc: JSON? = nil,
            email: String? = nil,
            emailConfirmed: Bool? = nil,
            emailAuthFactor: Bool? = nil,
            active: Bool? = nil,
            status: BlueskyContracts2.Com.Atproto.Server.Reply.CreateSession.Status? = nil
        ) {
            self.accessJwt = accessJwt
            self.refreshJwt = refreshJwt
            self.handle = handle
            self.did = did
            self.didDoc = didDoc
            self.email = email
            self.emailConfirmed = emailConfirmed
            self.emailAuthFactor = emailAuthFactor
            self.active = active
            self.status = status
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeServer: Hashable, Sendable, JSON.Coded {
        @Named("availableUserDomains")
        public var availableUserDomains: [String]
        public var did: Coder::Coder.Text<W3C.DID>
        @Named("inviteCodeRequired")
        public var inviteCodeRequired: Bool?
        @Named("phoneVerificationRequired")
        public var phoneVerificationRequired: Bool?
        @Named("blobUploadLimit")
        public var blobUploadLimit: Int64?
        public var links: Bluesky.ComAtprotoServerDescribeServerLinks?
        public var contact: Bluesky.ComAtprotoServerDescribeServerContact?

        public init(
            availableUserDomains: [String],
            did: Coder::Coder.Text<W3C.DID>,
            inviteCodeRequired: Bool? = nil,
            phoneVerificationRequired: Bool? = nil,
            blobUploadLimit: Int64? = nil,
            links: Bluesky.ComAtprotoServerDescribeServerLinks? = nil,
            contact: Bluesky.ComAtprotoServerDescribeServerContact? = nil
        ) {
            self.availableUserDomains = availableUserDomains
            self.did = did
            self.inviteCodeRequired = inviteCodeRequired
            self.phoneVerificationRequired = phoneVerificationRequired
            self.blobUploadLimit = blobUploadLimit
            self.links = links
            self.contact = contact
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountInviteCodes: Hashable, Sendable, JSON.Coded {
        public var codes: [Bluesky.ComAtprotoServerDefsInviteCode]

        public init(codes: [Bluesky.ComAtprotoServerDefsInviteCode]) {
            self.codes = codes
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetServiceAuth: Hashable, Sendable, JSON.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSession: Hashable, Sendable, JSON.Coded {
        public var handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>
        public var did: Coder::Coder.Text<W3C.DID>
        @Named("didDoc")
        public var didDoc: JSON?
        public var email: String?
        @Named("emailConfirmed")
        public var emailConfirmed: Bool?
        @Named("emailAuthFactor")
        public var emailAuthFactor: Bool?
        public var active: Bool?
        public var status: BlueskyContracts2.Com.Atproto.Server.Reply.GetSession.Status?

        public init(
            handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>,
            did: Coder::Coder.Text<W3C.DID>,
            didDoc: JSON? = nil,
            email: String? = nil,
            emailConfirmed: Bool? = nil,
            emailAuthFactor: Bool? = nil,
            active: Bool? = nil,
            status: BlueskyContracts2.Com.Atproto.Server.Reply.GetSession.Status? = nil
        ) {
            self.handle = handle
            self.did = did
            self.didDoc = didDoc
            self.email = email
            self.emailConfirmed = emailConfirmed
            self.emailAuthFactor = emailAuthFactor
            self.active = active
            self.status = status
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAppPasswords: Hashable, Sendable, JSON.Coded {
        public var passwords: [Bluesky.ComAtprotoServerListAppPasswordsAppPassword]

        public init(passwords: [Bluesky.ComAtprotoServerListAppPasswordsAppPassword]) {
            self.passwords = passwords
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefreshSession: Hashable, Sendable, JSON.Coded {
        @Named("accessJwt")
        public var accessJwt: String
        @Named("refreshJwt")
        public var refreshJwt: String
        public var handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>
        public var did: Coder::Coder.Text<W3C.DID>
        @Named("didDoc")
        public var didDoc: JSON?
        public var email: String?
        @Named("emailConfirmed")
        public var emailConfirmed: Bool?
        @Named("emailAuthFactor")
        public var emailAuthFactor: Bool?
        public var active: Bool?
        public var status: BlueskyContracts2.Com.Atproto.Server.Reply.RefreshSession.Status?

        public init(
            accessJwt: String,
            refreshJwt: String,
            handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>,
            did: Coder::Coder.Text<W3C.DID>,
            didDoc: JSON? = nil,
            email: String? = nil,
            emailConfirmed: Bool? = nil,
            emailAuthFactor: Bool? = nil,
            active: Bool? = nil,
            status: BlueskyContracts2.Com.Atproto.Server.Reply.RefreshSession.Status? = nil
        ) {
            self.accessJwt = accessJwt
            self.refreshJwt = refreshJwt
            self.handle = handle
            self.did = did
            self.didDoc = didDoc
            self.email = email
            self.emailConfirmed = emailConfirmed
            self.emailAuthFactor = emailAuthFactor
            self.active = active
            self.status = status
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestEmailUpdate: Hashable, Sendable, JSON.Coded {
        @Named("tokenRequired")
        public var tokenRequired: Bool

        public init(tokenRequired: Bool) {
            self.tokenRequired = tokenRequired
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReserveKemKey: Hashable, Sendable, JSON.Coded {
        @Named("kemKey")
        public var kemKey: String

        public init(kemKey: String) {
            self.kemKey = kemKey
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReserveSigningKey: Hashable, Sendable, JSON.Coded {
        @Named("signingKey")
        public var signingKey: String

        public init(signingKey: String) {
            self.signingKey = signingKey
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Reply.CreateSession.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "takendown": .takendown
            case "suspended": .suspended
            case "deactivated": .deactivated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .takendown: "takendown"
        case .suspended: "suspended"
        case .deactivated: "deactivated"
        case .other(let value): value
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Reply.CreateSession {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case takendown
        case suspended
        case deactivated
        case other(String)
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Reply.GetSession.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "takendown": .takendown
            case "suspended": .suspended
            case "deactivated": .deactivated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .takendown: "takendown"
        case .suspended: "suspended"
        case .deactivated: "deactivated"
        case .other(let value): value
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Reply.GetSession {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case takendown
        case suspended
        case deactivated
        case other(String)
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Reply.RefreshSession.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "takendown": .takendown
            case "suspended": .suspended
            case "deactivated": .deactivated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .takendown: "takendown"
        case .suspended: "suspended"
        case .deactivated: "deactivated"
        case .other(let value): value
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Server.Reply.RefreshSession {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case takendown
        case suspended
        case deactivated
        case other(String)
    }
}
