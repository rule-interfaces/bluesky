public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_Form
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import W3C_DID
import W3C_DID_Form
import W3C_DID_JSON

extension BlueskyContracts2.Com.Atproto {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Managedspace: Managedspace.Interface, Sendable {
        public protocol Interface {
            func checkAccess(_ query: BlueskyContracts2.Com.Atproto.Managedspace.Request.CheckAccessQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Managedspace.Reply.CheckAccess
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Managedspace: HTTP.Interface {}

extension BlueskyContracts2.Com.Atproto.Managedspace.CheckAccess: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.managedspace.checkAccess"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Managedspace.Request.CheckAccessQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Managedspace {
    public enum Request {}
}

extension BlueskyContracts2.Com.Atproto.Managedspace.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CheckAccessQuery: Hashable, Sendable, Form.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var repo: Coder::Coder.Text<W3C.DID>?
        @Named("clientId")
        public var clientId: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>, repo: Coder::Coder.Text<W3C.DID>? = nil, clientId: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.space = space
            self.repo = repo
            self.clientId = clientId
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Managedspace {
    public enum Reply {}
}

extension BlueskyContracts2.Com.Atproto.Managedspace.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckAccess: Hashable, Sendable, JSON.Coded {
        public var read: Bool
        public var write: Bool

        public init(read: Bool, write: Bool) {
            self.read = read
            self.write = write
        }
    }
}
