public import Bluesky
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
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

extension BlueskyContracts3.Tools.Ozone {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Signature: Signature.Interface, Sendable {
        public protocol Interface {
            func findCorrelation(
                _ query: BlueskyContracts3.Tools.Ozone.Signature.Request.FindCorrelationQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Signature.Reply.FindCorrelation
            func findRelatedAccounts(
                _ query: BlueskyContracts3.Tools.Ozone.Signature.Request.FindRelatedAccountsQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Signature.Reply.FindRelatedAccounts
            func searchAccounts(
                _ query: BlueskyContracts3.Tools.Ozone.Signature.Request.SearchAccountsQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Signature.Reply.SearchAccounts
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Signature: HTTP.Interface {}

extension BlueskyContracts3.Tools.Ozone.Signature.FindCorrelation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.signature.findCorrelation"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Signature.Request.FindCorrelationQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Signature.FindRelatedAccounts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.signature.findRelatedAccounts"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Signature.Request.FindRelatedAccountsQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Signature.SearchAccounts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.signature.searchAccounts"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Signature.Request.SearchAccountsQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Signature {
    public enum Request {}
}

extension BlueskyContracts3.Tools.Ozone.Signature.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct FindCorrelationQuery: Hashable, Sendable, Form.Coded {
        public var dids: [Coder::Coder.Text<W3C.DID>]

        public init(dids: [Coder::Coder.Text<W3C.DID>]) {
            self.dids = dids
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Signature.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct FindRelatedAccountsQuery: Hashable, Sendable, Form.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        public var cursor: String?
        public var limit: Int64?

        public init(did: Coder::Coder.Text<W3C.DID>, cursor: String? = nil, limit: Int64? = nil) {
            self.did = did
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Signature.Request {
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

extension BlueskyContracts3.Tools.Ozone.Signature {
    public enum Reply {}
}

extension BlueskyContracts3.Tools.Ozone.Signature.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindCorrelation: Hashable, Sendable, JSON.Coded {
        public var details: [Bluesky.ToolsOzoneSignatureDefsSigDetail]

        public init(details: [Bluesky.ToolsOzoneSignatureDefsSigDetail]) {
            self.details = details
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Signature.Reply {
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

extension BlueskyContracts3.Tools.Ozone.Signature.Reply {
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
