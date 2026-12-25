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
    public struct Signature: Signature.Interface, Sendable {
        public protocol Interface {
            func findCorrelation(_ query: Bluesky.API.Tools.Ozone.Signature.Request.FindCorrelationQuery) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Signature.Reply.FindCorrelation
            func findRelatedAccounts(
                _ query: Bluesky.API.Tools.Ozone.Signature.Request.FindRelatedAccountsQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Signature.Reply.FindRelatedAccounts
            func searchAccounts(_ query: Bluesky.API.Tools.Ozone.Signature.Request.SearchAccountsQuery) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Signature.Reply.SearchAccounts
        }
    }
}

extension Bluesky.API.Tools.Ozone.Signature: HTTP.Interface {}

extension Bluesky.API.Tools.Ozone.Signature.FindCorrelation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.signature.findCorrelation"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Signature.Request.FindCorrelationQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Signature.FindRelatedAccounts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.signature.findRelatedAccounts"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Signature.Request.FindRelatedAccountsQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Signature.SearchAccounts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.signature.searchAccounts"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Signature.Request.SearchAccountsQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Signature {
    public enum Request {}
}

extension Bluesky.API.Tools.Ozone.Signature.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct FindCorrelationQuery: Hashable, Sendable, Form.Coded {
        public var dids: [String]

        public init(dids: [String]) {
            self.dids = dids
        }
    }
}

extension Bluesky.API.Tools.Ozone.Signature.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct FindRelatedAccountsQuery: Hashable, Sendable, Form.Coded {
        public var did: String
        public var cursor: String?
        public var limit: Int64?

        public init(did: String, cursor: String? = nil, limit: Int64? = nil) {
            self.did = did
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension Bluesky.API.Tools.Ozone.Signature.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchAccountsQuery: Hashable, Sendable, Form.Coded {
        public var values: [String]
        public var cursor: String?
        public var limit: Int64?

        public init(values: [String], cursor: String? = nil, limit: Int64? = nil) {
            self.values = values
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension Bluesky.API.Tools.Ozone.Signature {
    public enum Reply {}
}

extension Bluesky.API.Tools.Ozone.Signature.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindCorrelation: Hashable, Sendable, JSON.Coded {
        public var details: [Bluesky.ToolsOzoneSignatureDefsSigDetail]

        public init(details: [Bluesky.ToolsOzoneSignatureDefsSigDetail]) {
            self.details = details
        }
    }
}

extension Bluesky.API.Tools.Ozone.Signature.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindRelatedAccounts: Hashable, Sendable, JSON.Coded {
        public var accounts: [Bluesky.ToolsOzoneSignatureFindRelatedAccountsRelatedAccount]
        public var cursor: String?

        public init(accounts: [Bluesky.ToolsOzoneSignatureFindRelatedAccountsRelatedAccount], cursor: String? = nil) {
            self.accounts = accounts
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Tools.Ozone.Signature.Reply {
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
