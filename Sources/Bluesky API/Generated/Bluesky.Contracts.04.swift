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
    public struct Contact: Contact.Interface, Sendable {
        public protocol Interface {
            func dismissMatch(_ request: Bluesky.API.App.Bsky.Contact.Request.DismissMatch) async throws(Bluesky.Failure) -> JSON
            func getMatches(_ query: Bluesky.API.App.Bsky.Contact.Request.GetMatchesQuery) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Contact.Reply.GetMatches
            func getSyncStatus() async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Contact.Reply.GetSyncStatus
            func importContacts(_ request: Bluesky.API.App.Bsky.Contact.Request.ImportContacts) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Contact.Reply.ImportContacts
            func removeData(_ request: JSON) async throws(Bluesky.Failure) -> JSON
            func sendNotification(_ request: Bluesky.API.App.Bsky.Contact.Request.SendNotification) async throws(Bluesky.Failure) -> JSON
            func startPhoneVerification(_ request: Bluesky.API.App.Bsky.Contact.Request.StartPhoneVerification) async throws(Bluesky.Failure) -> JSON
            func verifyPhone(_ request: Bluesky.API.App.Bsky.Contact.Request.VerifyPhone) async throws(Bluesky.Failure) -> Bluesky.API.App.Bsky.Contact.Reply.VerifyPhone
        }
    }
}

extension Bluesky.API.App.Bsky.Contact: HTTP.Interface {}

extension Bluesky.API.App.Bsky.Contact.DismissMatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.contact.dismissMatch"
        HTTP.Body.json(Bluesky.API.App.Bsky.Contact.Request.DismissMatch.self)
    }
}

extension Bluesky.API.App.Bsky.Contact.GetMatches: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.contact.getMatches"
        HTTP.Query.form(Bluesky.API.App.Bsky.Contact.Request.GetMatchesQuery.self)
    }
}

extension Bluesky.API.App.Bsky.Contact.GetSyncStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.contact.getSyncStatus"
    }
}

extension Bluesky.API.App.Bsky.Contact.ImportContacts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.contact.importContacts"
        HTTP.Body.json(Bluesky.API.App.Bsky.Contact.Request.ImportContacts.self)
    }
}

extension Bluesky.API.App.Bsky.Contact.RemoveData: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.contact.removeData"
        HTTP.Body.json(JSON.self)
    }
}

extension Bluesky.API.App.Bsky.Contact.SendNotification: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.contact.sendNotification"
        HTTP.Body.json(Bluesky.API.App.Bsky.Contact.Request.SendNotification.self)
    }
}

extension Bluesky.API.App.Bsky.Contact.StartPhoneVerification: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.contact.startPhoneVerification"
        HTTP.Body.json(Bluesky.API.App.Bsky.Contact.Request.StartPhoneVerification.self)
    }
}

extension Bluesky.API.App.Bsky.Contact.VerifyPhone: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.contact.verifyPhone"
        HTTP.Body.json(Bluesky.API.App.Bsky.Contact.Request.VerifyPhone.self)
    }
}

extension Bluesky.API.App.Bsky.Contact {
    public enum Request {}
}

extension Bluesky.API.App.Bsky.Contact.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DismissMatch: Hashable, Sendable, JSON.Coded {
        public var subject: String

        public init(subject: String) {
            self.subject = subject
        }
    }
}

extension Bluesky.API.App.Bsky.Contact.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetMatchesQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.App.Bsky.Contact.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportContacts: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var contacts: [String]

        public init(token: String, contacts: [String]) {
            self.token = token
            self.contacts = contacts
        }
    }
}

extension Bluesky.API.App.Bsky.Contact.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendNotification: Hashable, Sendable, JSON.Coded {
        public var from: String
        public var to: String

        public init(from: String, to: String) {
            self.from = from
            self.to = to
        }
    }
}

extension Bluesky.API.App.Bsky.Contact.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartPhoneVerification: Hashable, Sendable, JSON.Coded {
        public var phone: String

        public init(phone: String) {
            self.phone = phone
        }
    }
}

extension Bluesky.API.App.Bsky.Contact.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerifyPhone: Hashable, Sendable, JSON.Coded {
        public var phone: String
        public var code: String

        public init(phone: String, code: String) {
            self.phone = phone
            self.code = code
        }
    }
}

extension Bluesky.API.App.Bsky.Contact {
    public enum Reply {}
}

extension Bluesky.API.App.Bsky.Contact.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMatches: Hashable, Sendable, JSON.Coded {
        public var matches: [Bluesky.AppBskyActorDefsProfileView]
        public var cursor: String?

        public init(matches: [Bluesky.AppBskyActorDefsProfileView], cursor: String? = nil) {
            self.matches = matches
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.App.Bsky.Contact.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSyncStatus: Hashable, Sendable, JSON.Coded {
        @Named("syncStatus")
        public var syncStatus: Bluesky.AppBskyContactDefsSyncStatus?

        public init(syncStatus: Bluesky.AppBskyContactDefsSyncStatus? = nil) {
            self.syncStatus = syncStatus
        }
    }
}

extension Bluesky.API.App.Bsky.Contact.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportContacts: Hashable, Sendable, JSON.Coded {
        @Named("matchesAndContactIndexes")
        public var matchesAndContactIndexes: [Bluesky.AppBskyContactDefsMatchAndContactIndex]

        public init(matchesAndContactIndexes: [Bluesky.AppBskyContactDefsMatchAndContactIndex]) {
            self.matchesAndContactIndexes = matchesAndContactIndexes
        }
    }
}

extension Bluesky.API.App.Bsky.Contact.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerifyPhone: Hashable, Sendable, JSON.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}
