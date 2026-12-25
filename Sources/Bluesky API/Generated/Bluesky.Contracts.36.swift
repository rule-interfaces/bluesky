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
    public struct Hosting: Hosting.Interface, Sendable {
        public protocol Interface {
            func getAccountHistory(_ query: Bluesky.API.Tools.Ozone.Hosting.Request.GetAccountHistoryQuery) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Hosting.Reply.GetAccountHistory
        }
    }
}

extension Bluesky.API.Tools.Ozone.Hosting: HTTP.Interface {}

extension Bluesky.API.Tools.Ozone.Hosting.GetAccountHistory: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.hosting.getAccountHistory"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Hosting.Request.GetAccountHistoryQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Hosting {
    public enum Request {}
}

extension Bluesky.API.Tools.Ozone.Hosting.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountHistoryQuery: Hashable, Sendable, Form.Coded {
        public var did: String
        public var events: [String]?
        public var cursor: String?
        public var limit: Int64?

        public init(did: String, events: [String]? = nil, cursor: String? = nil, limit: Int64? = nil) {
            self.did = did
            self.events = events
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension Bluesky.API.Tools.Ozone.Hosting {
    public enum Reply {}
}

extension Bluesky.API.Tools.Ozone.Hosting.Reply {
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
