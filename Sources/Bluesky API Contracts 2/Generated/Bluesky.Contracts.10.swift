public import Bluesky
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
    public struct Label: Label.Interface, Sendable {
        public protocol Interface {
            func queryLabels(_ query: BlueskyContracts2.Com.Atproto.Label.Request.QueryLabelsQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Label.Reply.QueryLabels
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Label: HTTP.Interface {}

extension BlueskyContracts2.Com.Atproto.Label.QueryLabels: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.label.queryLabels"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Label.Request.QueryLabelsQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Label {
    public enum Request {}
}

extension BlueskyContracts2.Com.Atproto.Label.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct QueryLabelsQuery: Hashable, Sendable, Form.Coded {
        @Named("uriPatterns")
        public var uriPatterns: [String]
        public var sources: [Coder::Coder.Text<W3C.DID>]?
        public var limit: Int64?
        public var cursor: String?

        public init(uriPatterns: [String], sources: [Coder::Coder.Text<W3C.DID>]? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.uriPatterns = uriPatterns
            self.sources = sources
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Label {
    public enum Reply {}
}

extension BlueskyContracts2.Com.Atproto.Label.Reply {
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
