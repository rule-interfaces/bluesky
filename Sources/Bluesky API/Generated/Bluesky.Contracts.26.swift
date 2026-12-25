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
    public struct Memberspace: Memberspace.Interface, Sendable {
        public protocol Interface {
            func listMembers(_ query: Bluesky.API.Com.Atproto.Memberspace.Request.ListMembersQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Memberspace.Reply.ListMembers
            func putMembers(_ request: Bluesky.API.Com.Atproto.Memberspace.Request.PutMembers) async throws(Bluesky.Failure)
            func removeMembers(_ request: Bluesky.API.Com.Atproto.Memberspace.Request.RemoveMembers) async throws(Bluesky.Failure)
        }
    }
}

extension Bluesky.API.Com.Atproto.Memberspace: HTTP.Interface {}

extension Bluesky.API.Com.Atproto.Memberspace.ListMembers: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.memberspace.listMembers"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Memberspace.Request.ListMembersQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Memberspace.PutMembers: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.memberspace.putMembers"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Memberspace.Request.PutMembers.self)
    }
}

extension Bluesky.API.Com.Atproto.Memberspace.RemoveMembers: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.memberspace.removeMembers"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Memberspace.Request.RemoveMembers.self)
    }
}

extension Bluesky.API.Com.Atproto.Memberspace {
    public enum Request {}
}

extension Bluesky.API.Com.Atproto.Memberspace.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListMembersQuery: Hashable, Sendable, Form.Coded {
        public var space: String
        public var limit: Int64?
        public var cursor: String?

        public init(space: String, limit: Int64? = nil, cursor: String? = nil) {
            self.space = space
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Com.Atproto.Memberspace.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutMembers: Hashable, Sendable, JSON.Coded {
        public var space: String
        public var members: [Bluesky.ComAtprotoMemberspaceDefsMember]

        public init(space: String, members: [Bluesky.ComAtprotoMemberspaceDefsMember]) {
            self.space = space
            self.members = members
        }
    }
}

extension Bluesky.API.Com.Atproto.Memberspace.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveMembers: Hashable, Sendable, JSON.Coded {
        public var space: String
        public var dids: [String]

        public init(space: String, dids: [String]) {
            self.space = space
            self.dids = dids
        }
    }
}

extension Bluesky.API.Com.Atproto.Memberspace {
    public enum Reply {}
}

extension Bluesky.API.Com.Atproto.Memberspace.Reply {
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
