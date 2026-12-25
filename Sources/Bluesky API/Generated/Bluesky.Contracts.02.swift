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

extension Bluesky.API.App.Bsky {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ageassurance: Ageassurance.Interface, Sendable {
        public protocol Interface {
            func begin(_ request: Bluesky.API.App.Bsky.Ageassurance.Request.Begin) async throws(Bluesky.Failure) -> Bluesky.AppBskyAgeassuranceDefsState
            func getConfig() async throws(Bluesky.Failure) -> Bluesky.AppBskyAgeassuranceDefsConfig
            func getState(_ query: Bluesky.API.App.Bsky.Ageassurance.Request.GetStateQuery) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Ageassurance.Reply.GetState
        }
    }
}

extension Bluesky.API.App.Bsky.Ageassurance: HTTP.Interface {}

extension Bluesky.API.App.Bsky.Ageassurance.Begin: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.ageassurance.begin"
        HTTP.Body.json(Bluesky.API.App.Bsky.Ageassurance.Request.Begin.self)
    }
}

extension Bluesky.API.App.Bsky.Ageassurance.GetConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.ageassurance.getConfig"
    }
}

extension Bluesky.API.App.Bsky.Ageassurance.GetState: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.ageassurance.getState"
        HTTP.Query.form(Bluesky.API.App.Bsky.Ageassurance.Request.GetStateQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Ageassurance {
    public enum Request {}
}

extension Bluesky.API.App.Bsky.Ageassurance.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Begin: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var language: String
        @Named("countryCode")
        public var countryCode: String
        @Named("regionCode")
        public var regionCode: String?

        public init(email: String, language: String, countryCode: String, regionCode: String? = nil) {
            self.email = email
            self.language = language
            self.countryCode = countryCode
            self.regionCode = regionCode
        }
    }
}

extension Bluesky.API.App.Bsky.Ageassurance.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetStateQuery: Hashable, Sendable, Form.Coded {
        @Named("countryCode")
        public var countryCode: String
        @Named("regionCode")
        public var regionCode: String?

        public init(countryCode: String, regionCode: String? = nil) {
            self.countryCode = countryCode
            self.regionCode = regionCode
        }
    }
}

extension Bluesky.API.App.Bsky.Ageassurance {
    public enum Reply {}
}

extension Bluesky.API.App.Bsky.Ageassurance.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetState: Hashable, Sendable, JSON.Coded {
        public var state: Bluesky.AppBskyAgeassuranceDefsState
        public var metadata: Bluesky.AppBskyAgeassuranceDefsStateMetadata

        public init(state: Bluesky.AppBskyAgeassuranceDefsState, metadata: Bluesky.AppBskyAgeassuranceDefsStateMetadata) {
            self.state = state
            self.metadata = metadata
        }
    }
}
