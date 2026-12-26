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
public import W3C_DID
import W3C_DID_Form
import W3C_DID_JSON

extension BlueskyContracts2.Com.Atproto {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Memberspace: Memberspace.Interface, Sendable {
        public protocol Interface {
            func listMembers(_ query: BlueskyContracts2.Com.Atproto.Memberspace.Request.ListMembersQuery) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Memberspace.Reply.ListMembers
            func putMembers(_ request: BlueskyContracts2.Com.Atproto.Memberspace.Request.PutMembers) async throws(Bluesky.Failure)
            func removeMembers(_ request: BlueskyContracts2.Com.Atproto.Memberspace.Request.RemoveMembers) async throws(Bluesky.Failure)
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Memberspace: HTTP.Interface {}

extension BlueskyContracts2.Com.Atproto.Memberspace.ListMembers: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.memberspace.listMembers"
        HTTP.Query.form(BlueskyContracts2.Com.Atproto.Memberspace.Request.ListMembersQuery.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Memberspace.PutMembers: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.memberspace.putMembers"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Memberspace.Request.PutMembers.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Memberspace.RemoveMembers: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.memberspace.removeMembers"
        HTTP.Body.json(BlueskyContracts2.Com.Atproto.Memberspace.Request.RemoveMembers.self)
    }
}

extension BlueskyContracts2.Com.Atproto.Memberspace {
    public enum Request {}
}

extension BlueskyContracts2.Com.Atproto.Memberspace.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListMembersQuery: Hashable, Sendable, Form.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var limit: Int64?
        public var cursor: String?

        public init(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>, limit: Int64? = nil, cursor: String? = nil) {
            self.space = space
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Memberspace.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutMembers: Hashable, Sendable, JSON.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var members: [Bluesky.ComAtprotoMemberspaceDefsMember]

        public init(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>, members: [Bluesky.ComAtprotoMemberspaceDefsMember]) {
            self.space = space
            self.members = members
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Memberspace.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveMembers: Hashable, Sendable, JSON.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        public var dids: [Coder::Coder.Text<W3C.DID>]

        public init(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>, dids: [Coder::Coder.Text<W3C.DID>]) {
            self.space = space
            self.dids = dids
        }
    }
}

extension BlueskyContracts2.Com.Atproto.Memberspace {
    public enum Reply {}
}

extension BlueskyContracts2.Com.Atproto.Memberspace.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMembers: Hashable, Sendable, JSON.Coded {
        public var members: [Bluesky.ComAtprotoMemberspaceDefsMember]
        public var cursor: String?

        public init(members: [Bluesky.ComAtprotoMemberspaceDefsMember], cursor: String? = nil) {
            self.members = members
            self.cursor = cursor
        }
    }
}
