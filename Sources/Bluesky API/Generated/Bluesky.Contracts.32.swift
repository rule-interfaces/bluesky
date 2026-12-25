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
    public struct Temp: Temp.Interface, Sendable {
        public protocol Interface {
            func addReservedHandle(_ request: Bluesky.API.Com.Atproto.Temp.Request.AddReservedHandle) async throws(Bluesky.Failure) -> JSON
            func checkHandleAvailability(
                _ query: Bluesky.API.Com.Atproto.Temp.Request.CheckHandleAvailabilityQuery
            ) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Temp.Reply.CheckHandleAvailability
            func checkSignupQueue() async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Temp.Reply.CheckSignupQueue
            func dereferenceScope(_ query: Bluesky.API.Com.Atproto.Temp.Request.DereferenceScopeQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Temp.Reply.DereferenceScope
            func fetchLabels(_ query: Bluesky.API.Com.Atproto.Temp.Request.FetchLabelsQuery) async throws(Bluesky.Failure) -> Bluesky.API.Com.Atproto.Temp.Reply.FetchLabels
            func requestPhoneVerification(_ request: Bluesky.API.Com.Atproto.Temp.Request.RequestPhoneVerification) async throws(Bluesky.Failure)
            func revokeAccountCredentials(_ request: Bluesky.API.Com.Atproto.Temp.Request.RevokeAccountCredentials) async throws(Bluesky.Failure)
        }
    }
}

extension Bluesky.API.Com.Atproto.Temp: HTTP.Interface {}

extension Bluesky.API.Com.Atproto.Temp.AddReservedHandle: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.temp.addReservedHandle"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Temp.Request.AddReservedHandle.self)
    }
}

extension Bluesky.API.Com.Atproto.Temp.CheckHandleAvailability: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.temp.checkHandleAvailability"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Temp.Request.CheckHandleAvailabilityQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Temp.CheckSignupQueue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.temp.checkSignupQueue"
    }
}

extension Bluesky.API.Com.Atproto.Temp.DereferenceScope: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.temp.dereferenceScope"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Temp.Request.DereferenceScopeQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Temp.FetchLabels: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/com.atproto.temp.fetchLabels"
        HTTP.Query.form(Bluesky.API.Com.Atproto.Temp.Request.FetchLabelsQuery.self)
    }
}

extension Bluesky.API.Com.Atproto.Temp.RequestPhoneVerification: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.temp.requestPhoneVerification"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Temp.Request.RequestPhoneVerification.self)
    }
}

extension Bluesky.API.Com.Atproto.Temp.RevokeAccountCredentials: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/com.atproto.temp.revokeAccountCredentials"
        HTTP.Body.json(Bluesky.API.Com.Atproto.Temp.Request.RevokeAccountCredentials.self)
    }
}

extension Bluesky.API.Com.Atproto.Temp {
    public enum Request {}
}

extension Bluesky.API.Com.Atproto.Temp.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddReservedHandle: Hashable, Sendable, JSON.Coded {
        public var handle: String

        public init(handle: String) {
            self.handle = handle
        }
    }
}

extension Bluesky.API.Com.Atproto.Temp.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CheckHandleAvailabilityQuery: Hashable, Sendable, Form.Coded {
        public var handle: String
        public var email: String?
        @Named("birthDate")
        public var birthDate: String?

        public init(handle: String, email: String? = nil, birthDate: String? = nil) {
            self.handle = handle
            self.email = email
            self.birthDate = birthDate
        }
    }
}

extension Bluesky.API.Com.Atproto.Temp.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DereferenceScopeQuery: Hashable, Sendable, Form.Coded {
        public var scope: String

        public init(scope: String) {
            self.scope = scope
        }
    }
}

extension Bluesky.API.Com.Atproto.Temp.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct FetchLabelsQuery: Hashable, Sendable, Form.Coded {
        public var since: Int64?
        public var limit: Int64?

        public init(since: Int64? = nil, limit: Int64? = nil) {
            self.since = since
            self.limit = limit
        }
    }
}

extension Bluesky.API.Com.Atproto.Temp.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestPhoneVerification: Hashable, Sendable, JSON.Coded {
        @Named("phoneNumber")
        public var phoneNumber: String

        public init(phoneNumber: String) {
            self.phoneNumber = phoneNumber
        }
    }
}

extension Bluesky.API.Com.Atproto.Temp.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokeAccountCredentials: Hashable, Sendable, JSON.Coded {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension Bluesky.API.Com.Atproto.Temp {
    public enum Reply {}
}

extension Bluesky.API.Com.Atproto.Temp.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckHandleAvailability: Hashable, Sendable, JSON.Coded {
        public var handle: String
        public var result: Bluesky.API.Com.Atproto.Temp.Reply.CheckHandleAvailability.Result

        public init(handle: String, result: Bluesky.API.Com.Atproto.Temp.Reply.CheckHandleAvailability.Result) {
            self.handle = handle
            self.result = result
        }
    }
}

extension Bluesky.API.Com.Atproto.Temp.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckSignupQueue: Hashable, Sendable, JSON.Coded {
        public var activated: Bool
        @Named("placeInQueue")
        public var placeInQueue: Int64?
        @Named("estimatedTimeMs")
        public var estimatedTimeMs: Int64?

        public init(activated: Bool, placeInQueue: Int64? = nil, estimatedTimeMs: Int64? = nil) {
            self.activated = activated
            self.placeInQueue = placeInQueue
            self.estimatedTimeMs = estimatedTimeMs
        }
    }
}

extension Bluesky.API.Com.Atproto.Temp.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DereferenceScope: Hashable, Sendable, JSON.Coded {
        public var scope: String

        public init(scope: String) {
            self.scope = scope
        }
    }
}

extension Bluesky.API.Com.Atproto.Temp.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FetchLabels: Hashable, Sendable, JSON.Coded {
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]

        public init(labels: [Bluesky.ComAtprotoLabelDefsLabel]) {
            self.labels = labels
        }
    }
}

extension Bluesky.API.Com.Atproto.Temp.Reply.CheckHandleAvailability {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoTempCheckHandleAvailabilityResultAvailable(Bluesky.ComAtprotoTempCheckHandleAvailabilityResultAvailable)
        indirect case comAtprotoTempCheckHandleAvailabilityResultUnavailable(Bluesky.ComAtprotoTempCheckHandleAvailabilityResultUnavailable)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("com.atproto.temp.checkHandleAvailability#resultUnavailable") {
                        return .comAtprotoTempCheckHandleAvailabilityResultUnavailable(try Bluesky.ComAtprotoTempCheckHandleAvailabilityResultUnavailable.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("com.atproto.temp.checkHandleAvailability#resultAvailable") {
                        return .comAtprotoTempCheckHandleAvailabilityResultAvailable(try Bluesky.ComAtprotoTempCheckHandleAvailabilityResultAvailable.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .comAtprotoTempCheckHandleAvailabilityResultAvailable(let value): try Bluesky.ComAtprotoTempCheckHandleAvailabilityResultAvailable.coder.json(value)
                    case .comAtprotoTempCheckHandleAvailabilityResultUnavailable(let value): try Bluesky.ComAtprotoTempCheckHandleAvailabilityResultUnavailable.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
