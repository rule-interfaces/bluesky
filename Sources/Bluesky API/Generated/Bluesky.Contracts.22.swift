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
    public struct Identity: Identity.Interface, Sendable {
        public protocol Interface {
            func getRecommendedDidCredentials() async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Identity.Reply.GetRecommendedDidCredentials
            func refreshIdentity(_ request: Bluesky.API.Com.Atproto.Identity.Request.RefreshIdentity) async throws(Bluesky.Failure) -> Bluesky.ComAtprotoIdentityDefsIdentityInfo
            func requestPlcOperationSignature() async throws(Bluesky.Failure)
            func resolveDid(_ query: Bluesky.API.Com.Atproto.Identity.Request.ResolveDidQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Identity.Reply.ResolveDid
            func resolveHandle(_ query: Bluesky.API.Com.Atproto.Identity.Request.ResolveHandleQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Identity.Reply.ResolveHandle
            func resolveIdentity(_ query: Bluesky.API.Com.Atproto.Identity.Request.ResolveIdentityQuery) async throws(Bluesky.Failure) -> Bluesky.ComAtprotoIdentityDefsIdentityInfo
            func signPlcOperation(_ request: Bluesky.API.Com.Atproto.Identity.Request.SignPlcOperation) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Identity.Reply.SignPlcOperation
            func submitPlcOperation(_ request: Bluesky.API.Com.Atproto.Identity.Request.SubmitPlcOperation) async throws(Bluesky.Failure)
            func updateHandle(_ request: Bluesky.API.Com.Atproto.Identity.Request.UpdateHandle) async throws(Bluesky.Failure)
        }
    }
}

extension Bluesky.API.Com.Atproto.Identity: HTTP.Interface {}

extension Bluesky.API.Com.Atproto.Identity.GetRecommendedDidCredentials: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.identity.getRecommendedDidCredentials"
    }
}

extension Bluesky.API.Com.Atproto.Identity.RefreshIdentity: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.identity.refreshIdentity"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Identity.Request.RefreshIdentity.self)
    }
}

extension Bluesky.API.Com.Atproto.Identity.RequestPlcOperationSignature: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.identity.requestPlcOperationSignature"
    }
}

extension Bluesky.API.Com.Atproto.Identity.ResolveDid: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.identity.resolveDid"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Identity.Request.ResolveDidQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Identity.ResolveHandle: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.identity.resolveHandle"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Identity.Request.ResolveHandleQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Identity.ResolveIdentity: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.identity.resolveIdentity"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Identity.Request.ResolveIdentityQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Identity.SignPlcOperation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.identity.signPlcOperation"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Identity.Request.SignPlcOperation.self)
    }
}

extension Bluesky.API.Com.Atproto.Identity.SubmitPlcOperation: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.identity.submitPlcOperation"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Identity.Request.SubmitPlcOperation.self)
    }
}

extension Bluesky.API.Com.Atproto.Identity.UpdateHandle: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.identity.updateHandle"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Identity.Request.UpdateHandle.self)
    }
}

extension Bluesky.API.Com.Atproto.Identity {
    public enum Request {}
}

extension Bluesky.API.Com.Atproto.Identity.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefreshIdentity: Hashable, Sendable, JSON.Coded {
        public var identifier: String

        public init(identifier: String) {
            self.identifier = identifier
        }
    }
}

extension Bluesky.API.Com.Atproto.Identity.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ResolveDidQuery: Hashable, Sendable, Form.Coded {
        public var did: String

        public init(did: String) {
            self.did = did
        }
    }
}

extension Bluesky.API.Com.Atproto.Identity.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ResolveHandleQuery: Hashable, Sendable, Form.Coded {
        public var handle: String

        public init(handle: String) {
            self.handle = handle
        }
    }
}

extension Bluesky.API.Com.Atproto.Identity.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ResolveIdentityQuery: Hashable, Sendable, Form.Coded {
        public var identifier: String

        public init(identifier: String) {
            self.identifier = identifier
        }
    }
}

extension Bluesky.API.Com.Atproto.Identity.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignPlcOperation: Hashable, Sendable, JSON.Coded {
        public var token: String?
        @Named("rotationKeys")
        public var rotationKeys: [String]?
        @Named("alsoKnownAs")
        public var alsoKnownAs: [String]?
        @Named("verificationMethods")
        public var verificationMethods: JSON?
        public var services: JSON?

        public init(token: String? = nil, rotationKeys: [String]? = nil, alsoKnownAs: [String]? = nil, verificationMethods: JSON? = nil, services: JSON? = nil) {
            self.token = token
            self.rotationKeys = rotationKeys
            self.alsoKnownAs = alsoKnownAs
            self.verificationMethods = verificationMethods
            self.services = services
        }
    }
}

extension Bluesky.API.Com.Atproto.Identity.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitPlcOperation: Hashable, Sendable, JSON.Coded {
        public var operation: JSON

        public init(operation: JSON) {
            self.operation = operation
        }
    }
}

extension Bluesky.API.Com.Atproto.Identity.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateHandle: Hashable, Sendable, JSON.Coded {
        public var handle: String

        public init(handle: String) {
            self.handle = handle
        }
    }
}

extension Bluesky.API.Com.Atproto.Identity {
    public enum Reply {}
}

extension Bluesky.API.Com.Atproto.Identity.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRecommendedDidCredentials: Hashable, Sendable, JSON.Coded {
        @Named("rotationKeys")
        public var rotationKeys: [String]?
        @Named("alsoKnownAs")
        public var alsoKnownAs: [String]?
        @Named("verificationMethods")
        public var verificationMethods: JSON?
        public var services: JSON?

        public init(rotationKeys: [String]? = nil, alsoKnownAs: [String]? = nil, verificationMethods: JSON? = nil, services: JSON? = nil) {
            self.rotationKeys = rotationKeys
            self.alsoKnownAs = alsoKnownAs
            self.verificationMethods = verificationMethods
            self.services = services
        }
    }
}

extension Bluesky.API.Com.Atproto.Identity.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolveDid: Hashable, Sendable, JSON.Coded {
        @Named("didDoc")
        public var didDoc: JSON

        public init(didDoc: JSON) {
            self.didDoc = didDoc
        }
    }
}

extension Bluesky.API.Com.Atproto.Identity.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolveHandle: Hashable, Sendable, JSON.Coded {
        public var did: String

        public init(did: String) {
            self.did = did
        }
    }
}

extension Bluesky.API.Com.Atproto.Identity.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignPlcOperation: Hashable, Sendable, JSON.Coded {
        public var operation: JSON

        public init(operation: JSON) {
            self.operation = operation
        }
    }
}
