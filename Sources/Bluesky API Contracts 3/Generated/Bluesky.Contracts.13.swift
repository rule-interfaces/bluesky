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

extension BlueskyContracts3.Tools.Ozone {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verification: Verification.Interface, Sendable {
        public protocol Interface {
            func grantVerifications(
                _ request: BlueskyContracts3.Tools.Ozone.Verification.Request.GrantVerifications
            ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Verification.Reply.GrantVerifications
            func listVerifications(
                _ query: BlueskyContracts3.Tools.Ozone.Verification.Request.ListVerificationsQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Verification.Reply.ListVerifications
            func revokeVerifications(
                _ request: BlueskyContracts3.Tools.Ozone.Verification.Request.RevokeVerifications
            ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Verification.Reply.RevokeVerifications
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Verification: HTTP.Interface {}

extension BlueskyContracts3.Tools.Ozone.Verification.GrantVerifications: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.verification.grantVerifications"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Verification.Request.GrantVerifications.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Verification.ListVerifications: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.verification.listVerifications"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Verification.Request.ListVerificationsQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Verification.RevokeVerifications: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.verification.revokeVerifications"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Verification.Request.RevokeVerifications.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Verification {
    public enum Request {}
}

extension BlueskyContracts3.Tools.Ozone.Verification.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantVerifications: Hashable, Sendable, JSON.Coded {
        public var verifications: [Bluesky.ToolsOzoneVerificationGrantVerificationsVerificationInput]

        public init(verifications: [Bluesky.ToolsOzoneVerificationGrantVerificationsVerificationInput]) {
            self.verifications = verifications
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Verification.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListVerificationsQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var limit: Int64?
        @Named("createdAfter")
        public var createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdBefore")
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var issuers: [Coder::Coder.Text<W3C.DID>]?
        public var subjects: [Coder::Coder.Text<W3C.DID>]?
        @Named("sortDirection")
        public var sortDirection: BlueskyContracts3.Tools.Ozone.Verification.Request.ListVerificationsQuery.SortDirection?
        @Named("isRevoked")
        public var isRevoked: Bool?

        public init(
            cursor: String? = nil,
            limit: Int64? = nil,
            createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            issuers: [Coder::Coder.Text<W3C.DID>]? = nil,
            subjects: [Coder::Coder.Text<W3C.DID>]? = nil,
            sortDirection: BlueskyContracts3.Tools.Ozone.Verification.Request.ListVerificationsQuery.SortDirection? = nil,
            isRevoked: Bool? = nil
        ) {
            self.cursor = cursor
            self.limit = limit
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.issuers = issuers
            self.subjects = subjects
            self.sortDirection = sortDirection
            self.isRevoked = isRevoked
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Verification.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokeVerifications: Hashable, Sendable, JSON.Coded {
        public var uris: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]
        @Named("revokeReason")
        public var revokeReason: String?

        public init(uris: [Coder::Coder.Text<Bluesky.ATProtocol.URI>], revokeReason: String? = nil) {
            self.uris = uris
            self.revokeReason = revokeReason
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Verification {
    public enum Reply {}
}

extension BlueskyContracts3.Tools.Ozone.Verification.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantVerifications: Hashable, Sendable, JSON.Coded {
        public var verifications: [Bluesky.ToolsOzoneVerificationDefsVerificationView]
        @Named("failedVerifications")
        public var failedVerifications: [Bluesky.ToolsOzoneVerificationGrantVerificationsGrantError]

        public init(verifications: [Bluesky.ToolsOzoneVerificationDefsVerificationView], failedVerifications: [Bluesky.ToolsOzoneVerificationGrantVerificationsGrantError]) {
            self.verifications = verifications
            self.failedVerifications = failedVerifications
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Verification.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListVerifications: Hashable, Sendable, JSON.Coded {
        public var verifications: [Bluesky.ToolsOzoneVerificationDefsVerificationView]
        public var cursor: String?

        public init(verifications: [Bluesky.ToolsOzoneVerificationDefsVerificationView], cursor: String? = nil) {
            self.verifications = verifications
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Verification.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokeVerifications: Hashable, Sendable, JSON.Coded {
        @Named("revokedVerifications")
        public var revokedVerifications: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]
        @Named("failedRevocations")
        public var failedRevocations: [Bluesky.ToolsOzoneVerificationRevokeVerificationsRevokeError]

        public init(revokedVerifications: [Coder::Coder.Text<Bluesky.ATProtocol.URI>], failedRevocations: [Bluesky.ToolsOzoneVerificationRevokeVerificationsRevokeError]) {
            self.revokedVerifications = revokedVerifications
            self.failedRevocations = failedRevocations
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Verification.Request.ListVerificationsQuery.SortDirection {
    public var description: String { rawValue }
}

extension BlueskyContracts3.Tools.Ozone.Verification.Request.ListVerificationsQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
