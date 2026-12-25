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
    public struct Lexicon: Lexicon.Interface, Sendable {
        public protocol Interface {
            func resolveLexicon(_ query: Bluesky.API.Com.Atproto.Lexicon.Request.ResolveLexiconQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Lexicon.Reply.ResolveLexicon
        }
    }
}

extension Bluesky.API.Com.Atproto.Lexicon: HTTP.Interface {}

extension Bluesky.API.Com.Atproto.Lexicon.ResolveLexicon: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.lexicon.resolveLexicon"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Lexicon.Request.ResolveLexiconQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Lexicon {
    public enum Request {}
}

extension Bluesky.API.Com.Atproto.Lexicon.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ResolveLexiconQuery: Hashable, Sendable, Form.Coded {
        public var nsid: String

        public init(nsid: String) {
            self.nsid = nsid
        }
    }
}

extension Bluesky.API.Com.Atproto.Lexicon {
    public enum Reply {}
}

extension Bluesky.API.Com.Atproto.Lexicon.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolveLexicon: Hashable, Sendable, JSON.Coded {
        public var cid: String
        public var schema: Bluesky.ComAtprotoLexiconSchema
        public var uri: String

        public init(cid: String, schema: Bluesky.ComAtprotoLexiconSchema, uri: String) {
            self.cid = cid
            self.schema = schema
            self.uri = uri
        }
    }
}
