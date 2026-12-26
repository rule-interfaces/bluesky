public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_Form
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_Form
import W3C_DID_JSON

extension BlueskyContracts2.Com.Atproto {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Admin: Admin.Interface, Sendable {
        public protocol Interface {
            func deleteAccount(_ request: BlueskyContracts2.Com.Atproto.Admin.Request.DeleteAccount) async throws(Bluesky.Failure)
            func disableAccountInvites(_ request: BlueskyContracts2.Com.Atproto.Admin.Request.DisableAccountInvites) async throws(Bluesky.Failure)
            func disableInviteCodes(_ request: BlueskyContracts2.Com.Atproto.Admin.Request.DisableInviteCodes) async throws(Bluesky.Failure)
            func enableAccountInvites(_ request: BlueskyContracts2.Com.Atproto.Admin.Request.EnableAccountInvites) async throws(Bluesky.Failure)
            func getAccountInfo(_ query: BlueskyContracts2.Com.Atproto.Admin.Request.GetAccountInfoQuery) async throws(Bluesky.Failure) -> Bluesky.ComAtprotoAdminDefsAccountView
            func getAccountInfos(_ query: BlueskyContracts2.Com.Atproto.Admin.Request.GetAccountInfosQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Admin.Reply.GetAccountInfos
            func getInviteCodes(_ query: BlueskyContracts2.Com.Atproto.Admin.Request.GetInviteCodesQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Admin.Reply.GetInviteCodes
            func getSubjectStatus(
                _ query: BlueskyContracts2.Com.Atproto.Admin.Request.GetSubjectStatusQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Admin.Reply.GetSubjectStatus
            func searchAccounts(_ query: BlueskyContracts2.Com.Atproto.Admin.Request.SearchAccountsQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Admin.Reply.SearchAccounts
            func sendEmail(_ request: BlueskyContracts2.Com.Atproto.Admin.Request.SendEmail) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Admin.Reply.SendEmail
            func updateAccountEmail(_ request: BlueskyContracts2.Com.Atproto.Admin.Request.UpdateAccountEmail) async throws(Bluesky.Failure)
            func updateAccountHandle(_ request: BlueskyContracts2.Com.Atproto.Admin.Request.UpdateAccountHandle) async throws(Bluesky.Failure)
            func updateAccountPassword(_ request: BlueskyContracts2.Com.Atproto.Admin.Request.UpdateAccountPassword) async throws(Bluesky.Failure)
            func updateAccountSigningKey(_ request: BlueskyContracts2.Com.Atproto.Admin.Request.UpdateAccountSigningKey) async throws(Bluesky.Failure)
            func updateSubjectStatus(
                _ request: BlueskyContracts2.Com.Atproto.Admin.Request.UpdateSubjectStatus
            ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Admin.Reply.UpdateSubjectStatus
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Admin: HTTP.Interface {}

extension BlueskyContracts2.Com.Atproto.Admin.DeleteAccount: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.admin.deleteAccount"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Admin.Request.DeleteAccount.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.DisableAccountInvites: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.admin.disableAccountInvites"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Admin.Request.DisableAccountInvites.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.DisableInviteCodes: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.admin.disableInviteCodes"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Admin.Request.DisableInviteCodes.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.EnableAccountInvites: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.admin.enableAccountInvites"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Admin.Request.EnableAccountInvites.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.GetAccountInfo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.admin.getAccountInfo"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Admin.Request.GetAccountInfoQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.GetAccountInfos: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.admin.getAccountInfos"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Admin.Request.GetAccountInfosQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.GetInviteCodes: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.admin.getInviteCodes"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Admin.Request.GetInviteCodesQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.GetSubjectStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.admin.getSubjectStatus"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Admin.Request.GetSubjectStatusQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.SearchAccounts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.admin.searchAccounts"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Admin.Request.SearchAccountsQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.SendEmail: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.admin.sendEmail"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Admin.Request.SendEmail.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.UpdateAccountEmail: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.admin.updateAccountEmail"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Admin.Request.UpdateAccountEmail.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.UpdateAccountHandle: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.admin.updateAccountHandle"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Admin.Request.UpdateAccountHandle.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.UpdateAccountPassword: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.admin.updateAccountPassword"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Admin.Request.UpdateAccountPassword.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.UpdateAccountSigningKey: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.admin.updateAccountSigningKey"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Admin.Request.UpdateAccountSigningKey.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.UpdateSubjectStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.admin.updateSubjectStatus"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Admin.Request.UpdateSubjectStatus.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Admin {
    public enum Request {}
}

extension BlueskyContracts2.Com.Atproto.Admin.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccount: Hashable, Sendable, JSON.Coded {
        public var did: Coder::Coder.Text<W3C.DID>

        public init(did: Coder::Coder.Text<W3C.DID>) {
            self.did = did
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisableAccountInvites: Hashable, Sendable, JSON.Coded {
        public var account: Coder::Coder.Text<W3C.DID>
        public var note: String?

        public init(account: Coder::Coder.Text<W3C.DID>, note: String? = nil) {
            self.account = account
            self.note = note
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisableInviteCodes: Hashable, Sendable, JSON.Coded {
        public var codes: [String]?
        public var accounts: [String]?

        public init(codes: [String]? = nil, accounts: [String]? = nil) {
            self.codes = codes
            self.accounts = accounts
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnableAccountInvites: Hashable, Sendable, JSON.Coded {
        public var account: Coder::Coder.Text<W3C.DID>
        public var note: String?

        public init(account: Coder::Coder.Text<W3C.DID>, note: String? = nil) {
            self.account = account
            self.note = note
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountInfoQuery: Hashable, Sendable, Form.Coded {
        public var did: Coder::Coder.Text<W3C.DID>

        public init(did: Coder::Coder.Text<W3C.DID>) {
            self.did = did
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountInfosQuery: Hashable, Sendable, Form.Coded {
        public var dids: [Coder::Coder.Text<W3C.DID>]

        public init(dids: [Coder::Coder.Text<W3C.DID>]) {
            self.dids = dids
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetInviteCodesQuery: Hashable, Sendable, Form.Coded {
        public var sort: String?
        public var limit: Int64?
        public var cursor: String?

        public init(sort: String? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.sort = sort
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSubjectStatusQuery: Hashable, Sendable, Form.Coded {
        public var did: Coder::Coder.Text<W3C.DID>?
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>?
        public var blob: Coder::Coder.Text<Bluesky.ATProtocol.CID>?

        public init(did: Coder::Coder.Text<W3C.DID>? = nil, uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil, blob: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil) {
            self.did = did
            self.uri = uri
            self.blob = blob
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchAccountsQuery: Hashable, Sendable, Form.Coded {
        public var email: String?
        public var cursor: String?
        public var limit: Int64?

        public init(email: String? = nil, cursor: String? = nil, limit: Int64? = nil) {
            self.email = email
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendEmail: Hashable, Sendable, JSON.Coded {
        @Named("recipientDid")
        public var recipientDid: Coder::Coder.Text<W3C.DID>
        public var content: String
        @Named("senderDid")
        public var senderDid: Coder::Coder.Text<W3C.DID>
        public var subject: String?
        public var comment: String?

        public init(recipientDid: Coder::Coder.Text<W3C.DID>, content: String, senderDid: Coder::Coder.Text<W3C.DID>, subject: String? = nil, comment: String? = nil) {
            self.recipientDid = recipientDid
            self.content = content
            self.senderDid = senderDid
            self.subject = subject
            self.comment = comment
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountEmail: Hashable, Sendable, JSON.Coded {
        public var account: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>
        public var email: String

        public init(account: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>, email: String) {
            self.account = account
            self.email = email
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountHandle: Hashable, Sendable, JSON.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        public var handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>

        public init(did: Coder::Coder.Text<W3C.DID>, handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>) {
            self.did = did
            self.handle = handle
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountPassword: Hashable, Sendable, JSON.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        public var password: String

        public init(did: Coder::Coder.Text<W3C.DID>, password: String) {
            self.did = did
            self.password = password
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountSigningKey: Hashable, Sendable, JSON.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        @Named("signingKey")
        public var signingKey: Coder::Coder.Text<W3C.DID>

        public init(did: Coder::Coder.Text<W3C.DID>, signingKey: Coder::Coder.Text<W3C.DID>) {
            self.did = did
            self.signingKey = signingKey
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSubjectStatus: Hashable, Sendable, JSON.Coded {
        public var subject: BlueskyContracts2.Com.Atproto.Admin.Request.UpdateSubjectStatus.Subject
        public var takedown: Bluesky.ComAtprotoAdminDefsStatusAttr?
        public var deactivated: Bluesky.ComAtprotoAdminDefsStatusAttr?

        public init(
            subject: BlueskyContracts2.Com.Atproto.Admin.Request.UpdateSubjectStatus.Subject,
            takedown: Bluesky.ComAtprotoAdminDefsStatusAttr? = nil,
            deactivated: Bluesky.ComAtprotoAdminDefsStatusAttr? = nil
        ) {
            self.subject = subject
            self.takedown = takedown
            self.deactivated = deactivated
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Admin {
    public enum Reply {}
}

extension BlueskyContracts2.Com.Atproto.Admin.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountInfos: Hashable, Sendable, JSON.Coded {
        public var infos: [Bluesky.ComAtprotoAdminDefsAccountView]

        public init(infos: [Bluesky.ComAtprotoAdminDefsAccountView]) {
            self.infos = infos
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInviteCodes: Hashable, Sendable, JSON.Coded {
        public var codes: [Bluesky.ComAtprotoServerDefsInviteCode]
        public var cursor: String?

        public init(codes: [Bluesky.ComAtprotoServerDefsInviteCode], cursor: String? = nil) {
            self.codes = codes
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSubjectStatus: Hashable, Sendable, JSON.Coded {
        public var subject: BlueskyContracts2.Com.Atproto.Admin.Reply.GetSubjectStatus.Subject
        public var takedown: Bluesky.ComAtprotoAdminDefsStatusAttr?
        public var deactivated: Bluesky.ComAtprotoAdminDefsStatusAttr?

        public init(
            subject: BlueskyContracts2.Com.Atproto.Admin.Reply.GetSubjectStatus.Subject,
            takedown: Bluesky.ComAtprotoAdminDefsStatusAttr? = nil,
            deactivated: Bluesky.ComAtprotoAdminDefsStatusAttr? = nil
        ) {
            self.subject = subject
            self.takedown = takedown
            self.deactivated = deactivated
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchAccounts: Hashable, Sendable, JSON.Coded {
        public var accounts: [Bluesky.ComAtprotoAdminDefsAccountView]
        public var cursor: String?

        public init(accounts: [Bluesky.ComAtprotoAdminDefsAccountView], cursor: String? = nil) {
            self.accounts = accounts
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendEmail: Hashable, Sendable, JSON.Coded {
        public var sent: Bool

        public init(sent: Bool) {
            self.sent = sent
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSubjectStatus: Hashable, Sendable, JSON.Coded {
        public var subject: BlueskyContracts2.Com.Atproto.Admin.Reply.UpdateSubjectStatus.Subject
        public var takedown: Bluesky.ComAtprotoAdminDefsStatusAttr?

        public init(subject: BlueskyContracts2.Com.Atproto.Admin.Reply.UpdateSubjectStatus.Subject, takedown: Bluesky.ComAtprotoAdminDefsStatusAttr? = nil) {
            self.subject = subject
            self.takedown = takedown
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Reply.GetSubjectStatus.Subject {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("com.atproto.repo.strongRef") { return .comAtprotoRepoStrongRefMember(try Bluesky.ComAtprotoRepoStrongRefMember.coder.parse(json: json)) }
                if json.isObject && json["$type"] == .string("com.atproto.admin.defs#repoBlobRef") {
                    return .comAtprotoAdminDefsRepoBlobRef(try Bluesky.ComAtprotoAdminDefsRepoBlobRef.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("com.atproto.admin.defs#repoRef") { return .comAtprotoAdminDefsRepoRef(try Bluesky.ComAtprotoAdminDefsRepoRef.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .comAtprotoAdminDefsRepoRef(let value): try Bluesky.ComAtprotoAdminDefsRepoRef.coder.json(value)
                case .comAtprotoRepoStrongRefMember(let value): try Bluesky.ComAtprotoRepoStrongRefMember.coder.json(value)
                case .comAtprotoAdminDefsRepoBlobRef(let value): try Bluesky.ComAtprotoAdminDefsRepoBlobRef.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Reply.GetSubjectStatus {
    public enum Subject: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoAdminDefsRepoRef(Bluesky.ComAtprotoAdminDefsRepoRef)
        indirect case comAtprotoRepoStrongRefMember(Bluesky.ComAtprotoRepoStrongRefMember)
        indirect case comAtprotoAdminDefsRepoBlobRef(Bluesky.ComAtprotoAdminDefsRepoBlobRef)
        case other(JSON)
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Request.UpdateSubjectStatus.Subject {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("com.atproto.repo.strongRef") { return .comAtprotoRepoStrongRefMember(try Bluesky.ComAtprotoRepoStrongRefMember.coder.parse(json: json)) }
                if json.isObject && json["$type"] == .string("com.atproto.admin.defs#repoBlobRef") {
                    return .comAtprotoAdminDefsRepoBlobRef(try Bluesky.ComAtprotoAdminDefsRepoBlobRef.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("com.atproto.admin.defs#repoRef") { return .comAtprotoAdminDefsRepoRef(try Bluesky.ComAtprotoAdminDefsRepoRef.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .comAtprotoAdminDefsRepoRef(let value): try Bluesky.ComAtprotoAdminDefsRepoRef.coder.json(value)
                case .comAtprotoRepoStrongRefMember(let value): try Bluesky.ComAtprotoRepoStrongRefMember.coder.json(value)
                case .comAtprotoAdminDefsRepoBlobRef(let value): try Bluesky.ComAtprotoAdminDefsRepoBlobRef.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Request.UpdateSubjectStatus {
    public enum Subject: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoAdminDefsRepoRef(Bluesky.ComAtprotoAdminDefsRepoRef)
        indirect case comAtprotoRepoStrongRefMember(Bluesky.ComAtprotoRepoStrongRefMember)
        indirect case comAtprotoAdminDefsRepoBlobRef(Bluesky.ComAtprotoAdminDefsRepoBlobRef)
        case other(JSON)
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Reply.UpdateSubjectStatus.Subject {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("com.atproto.repo.strongRef") { return .comAtprotoRepoStrongRefMember(try Bluesky.ComAtprotoRepoStrongRefMember.coder.parse(json: json)) }
                if json.isObject && json["$type"] == .string("com.atproto.admin.defs#repoBlobRef") {
                    return .comAtprotoAdminDefsRepoBlobRef(try Bluesky.ComAtprotoAdminDefsRepoBlobRef.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("com.atproto.admin.defs#repoRef") { return .comAtprotoAdminDefsRepoRef(try Bluesky.ComAtprotoAdminDefsRepoRef.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .comAtprotoAdminDefsRepoRef(let value): try Bluesky.ComAtprotoAdminDefsRepoRef.coder.json(value)
                case .comAtprotoRepoStrongRefMember(let value): try Bluesky.ComAtprotoRepoStrongRefMember.coder.json(value)
                case .comAtprotoAdminDefsRepoBlobRef(let value): try Bluesky.ComAtprotoAdminDefsRepoBlobRef.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BlueskyContracts2.Com.Atproto.Admin.Reply.UpdateSubjectStatus {
    public enum Subject: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoAdminDefsRepoRef(Bluesky.ComAtprotoAdminDefsRepoRef)
        indirect case comAtprotoRepoStrongRefMember(Bluesky.ComAtprotoRepoStrongRefMember)
        indirect case comAtprotoAdminDefsRepoBlobRef(Bluesky.ComAtprotoAdminDefsRepoBlobRef)
        case other(JSON)
    }
}
