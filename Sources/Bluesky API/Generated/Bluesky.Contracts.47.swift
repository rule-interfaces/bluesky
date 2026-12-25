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

extension Bluesky.API.Tools.Ozone {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verification: Verification.Interface, Sendable {
        public protocol Interface {
            func grantVerifications(
                _ request: Bluesky.API.Tools.Ozone.Verification.Request.GrantVerifications
            ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Verification.Reply.GrantVerifications
            func listVerifications(
                _ query: Bluesky.API.Tools.Ozone.Verification.Request.ListVerificationsQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Verification.Reply.ListVerifications
            func revokeVerifications(
                _ request: Bluesky.API.Tools.Ozone.Verification.Request.RevokeVerifications
            ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Verification.Reply.RevokeVerifications
        }
    }
}

extension Bluesky.API.Tools.Ozone.Verification: HTTP.Interface {}

extension Bluesky.API.Tools.Ozone.Verification.GrantVerifications: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.verification.grantVerifications"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Verification.Request.GrantVerifications.self)
    }
}

extension Bluesky.API.Tools.Ozone.Verification.ListVerifications: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.verification.listVerifications"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Verification.Request.ListVerificationsQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Verification.RevokeVerifications: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.verification.revokeVerifications"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Verification.Request.RevokeVerifications.self)
    }
}

extension Bluesky.API.Tools.Ozone.Verification {
    public enum Request {}
}

extension Bluesky.API.Tools.Ozone.Verification.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantVerifications: Hashable, Sendable, JSON.Coded {
        public var verifications: [Bluesky.ToolsOzoneVerificationGrantVerificationsVerificationInput]

        public init(verifications: [Bluesky.ToolsOzoneVerificationGrantVerificationsVerificationInput]) {
            self.verifications = verifications
        }
    }
}

extension Bluesky.API.Tools.Ozone.Verification.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListVerificationsQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var limit: Int64?
        @Named("createdAfter")
        public var createdAfter: String?
        @Named("createdBefore")
        public var createdBefore: String?
        public var issuers: [String]?
        public var subjects: [String]?
        @Named("sortDirection")
        public var sortDirection: Bluesky.API.Tools.Ozone.Verification.Request.ListVerificationsQuery.SortDirection?
        @Named("isRevoked")
        public var isRevoked: Bool?

        public init(
            cursor: String? = nil,
            limit: Int64? = nil,
            createdAfter: String? = nil,
            createdBefore: String? = nil,
            issuers: [String]? = nil,
            subjects: [String]? = nil,
            sortDirection: Bluesky.API.Tools.Ozone.Verification.Request.ListVerificationsQuery.SortDirection? = nil,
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

extension Bluesky.API.Tools.Ozone.Verification.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokeVerifications: Hashable, Sendable, JSON.Coded {
        public var uris: [String]
        @Named("revokeReason")
        public var revokeReason: String?

        public init(uris: [String], revokeReason: String? = nil) {
            self.uris = uris
            self.revokeReason = revokeReason
        }
    }
}

extension Bluesky.API.Tools.Ozone.Verification {
    public enum Reply {}
}

extension Bluesky.API.Tools.Ozone.Verification.Reply {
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

extension Bluesky.API.Tools.Ozone.Verification.Reply {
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

extension Bluesky.API.Tools.Ozone.Verification.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokeVerifications: Hashable, Sendable, JSON.Coded {
        @Named("revokedVerifications")
        public var revokedVerifications: [String]
        @Named("failedRevocations")
        public var failedRevocations: [Bluesky.ToolsOzoneVerificationRevokeVerificationsRevokeError]

        public init(revokedVerifications: [String], failedRevocations: [Bluesky.ToolsOzoneVerificationRevokeVerificationsRevokeError]) {
            self.revokedVerifications = revokedVerifications
            self.failedRevocations = failedRevocations
        }
    }
}

extension Bluesky.API.Tools.Ozone.Verification.Request.ListVerificationsQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}
