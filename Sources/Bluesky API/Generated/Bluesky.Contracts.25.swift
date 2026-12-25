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
    public struct Managedspace: Managedspace.Interface, Sendable {
        public protocol Interface {
            func checkAccess(_ query: Bluesky.API.Com.Atproto.Managedspace.Request.CheckAccessQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Managedspace.Reply.CheckAccess
        }
    }
}

extension Bluesky.API.Com.Atproto.Managedspace: HTTP.Interface {}

extension Bluesky.API.Com.Atproto.Managedspace.CheckAccess: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.managedspace.checkAccess"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Managedspace.Request.CheckAccessQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Managedspace {
    public enum Request {}
}

extension Bluesky.API.Com.Atproto.Managedspace.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CheckAccessQuery: Hashable, Sendable, Form.Coded {
        public var space: String
        public var repo: String?
        @Named("clientId")
        public var clientId: String?

        public init(space: String, repo: String? = nil, clientId: String? = nil) {
            self.space = space
            self.repo = repo
            self.clientId = clientId
        }
    }
}

extension Bluesky.API.Com.Atproto.Managedspace {
    public enum Reply {}
}

extension Bluesky.API.Com.Atproto.Managedspace.Reply {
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
