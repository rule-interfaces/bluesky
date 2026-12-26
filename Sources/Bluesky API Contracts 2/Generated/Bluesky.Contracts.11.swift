public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_Form
import Bluesky_AT_Protocol_JSON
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

extension BlueskyContracts2.Com.Atproto {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lexicon: Lexicon.Interface, Sendable {
        public protocol Interface {
            func resolveLexicon(_ query: BlueskyContracts2.Com.Atproto.Lexicon.Request.ResolveLexiconQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Lexicon.Reply.ResolveLexicon
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Lexicon: HTTP.Interface {}

extension BlueskyContracts2.Com.Atproto.Lexicon.ResolveLexicon: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.lexicon.resolveLexicon"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Lexicon.Request.ResolveLexiconQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Lexicon {
    public enum Request {}
}

extension BlueskyContracts2.Com.Atproto.Lexicon.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ResolveLexiconQuery: Hashable, Sendable, Form.Coded {
        public var nsid: Coder::Coder.Text<Bluesky.ATProtocol.NSID>

        public init(nsid: Coder::Coder.Text<Bluesky.ATProtocol.NSID>) {
            self.nsid = nsid
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Lexicon {
    public enum Reply {}
}

extension BlueskyContracts2.Com.Atproto.Lexicon.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolveLexicon: Hashable, Sendable, JSON.Coded {
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        public var schema: Bluesky.ComAtprotoLexiconSchema
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>

        public init(cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>, schema: Bluesky.ComAtprotoLexiconSchema, uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.cid = cid
            self.schema = schema
            self.uri = uri
        }
    }
}
