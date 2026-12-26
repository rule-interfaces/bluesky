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
    public struct Hosting: Hosting.Interface, Sendable {
        public protocol Interface {
            func getAccountHistory(
                _ query: BlueskyContracts3.Tools.Ozone.Hosting.Request.GetAccountHistoryQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Hosting.Reply.GetAccountHistory
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Hosting: HTTP.Interface {}

extension BlueskyContracts3.Tools.Ozone.Hosting.GetAccountHistory: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.hosting.getAccountHistory"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Hosting.Request.GetAccountHistoryQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Hosting {
    public enum Request {}
}

extension BlueskyContracts3.Tools.Ozone.Hosting.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountHistoryQuery: Hashable, Sendable, Form.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        public var events: [String]?
        public var cursor: String?
        public var limit: Int64?

        public init(did: Coder::Coder.Text<W3C.DID>, events: [String]? = nil, cursor: String? = nil, limit: Int64? = nil) {
            self.did = did
            self.events = events
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Hosting {
    public enum Reply {}
}

extension BlueskyContracts3.Tools.Ozone.Hosting.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountHistory: Hashable, Sendable, JSON.Coded {
        public var events: [Bluesky.ToolsOzoneHostingGetAccountHistoryEvent]
        public var cursor: String?

        public init(events: [Bluesky.ToolsOzoneHostingGetAccountHistoryEvent], cursor: String? = nil) {
            self.events = events
            self.cursor = cursor
        }
    }
}
