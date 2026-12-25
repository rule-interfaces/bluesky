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

extension Bluesky.API.Com.Atproto {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Label: Label.Interface, Sendable {
        public protocol Interface {
            func queryLabels(_ query: Bluesky.API.Com.Atproto.Label.Request.QueryLabelsQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Label.Reply.QueryLabels
        }
    }
}

extension Bluesky.API.Com.Atproto.Label: HTTP.Interface {}

extension Bluesky.API.Com.Atproto.Label.QueryLabels: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.label.queryLabels"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Label.Request.QueryLabelsQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Label {
    public enum Request {}
}

extension Bluesky.API.Com.Atproto.Label.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct QueryLabelsQuery: Hashable, Sendable, Form.Coded {
        @Named("uriPatterns")
        public var uriPatterns: [String]
        public var sources: [String]?
        public var limit: Int64?
        public var cursor: String?

        public init(uriPatterns: [String], sources: [String]? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.uriPatterns = uriPatterns
            self.sources = sources
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Com.Atproto.Label {
    public enum Reply {}
}

extension Bluesky.API.Com.Atproto.Label.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryLabels: Hashable, Sendable, JSON.Coded {
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]
        public var cursor: String?

        public init(labels: [Bluesky.ComAtprotoLabelDefsLabel], cursor: String? = nil) {
            self.labels = labels
            self.cursor = cursor
        }
    }
}
