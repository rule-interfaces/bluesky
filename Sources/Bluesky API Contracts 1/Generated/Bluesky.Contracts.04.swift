public import Bluesky
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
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
public import W3C_DID
import W3C_DID_Form
import W3C_DID_JSON

extension BlueskyContracts1.App.Bsky {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contact: Contact.Interface, Sendable {
        public protocol Interface {
            func dismissMatch(_ request: BlueskyContracts1.App.Bsky.Contact.Request.DismissMatch) async throws(Bluesky.Failure) -> JSON
            func getMatches(_ query: BlueskyContracts1.App.Bsky.Contact.Request.GetMatchesQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Contact.Reply.GetMatches
            func getSyncStatus() async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Contact.Reply.GetSyncStatus
            func importContacts(_ request: BlueskyContracts1.App.Bsky.Contact.Request.ImportContacts) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Contact.Reply.ImportContacts
            func removeData(_ request: JSON) async throws(Bluesky.Failure) -> JSON
            func sendNotification(_ request: BlueskyContracts1.App.Bsky.Contact.Request.SendNotification) async throws(Bluesky.Failure) -> JSON
            func startPhoneVerification(_ request: BlueskyContracts1.App.Bsky.Contact.Request.StartPhoneVerification) async throws(Bluesky.Failure) -> JSON
            func verifyPhone(_ request: BlueskyContracts1.App.Bsky.Contact.Request.VerifyPhone) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Contact.Reply.VerifyPhone
        }
    }
}

extension BlueskyContracts1.App.Bsky.Contact: HTTP.Interface {}

extension BlueskyContracts1.App.Bsky.Contact.DismissMatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.contact.dismissMatch"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Contact.Request.DismissMatch.self)
    }
}

extension BlueskyContracts1.App.Bsky.Contact.GetMatches: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.contact.getMatches"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Contact.Request.GetMatchesQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Contact.GetSyncStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.contact.getSyncStatus"
    }
}

extension BlueskyContracts1.App.Bsky.Contact.ImportContacts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.contact.importContacts"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Contact.Request.ImportContacts.self)
    }
}

extension BlueskyContracts1.App.Bsky.Contact.RemoveData: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.contact.removeData"
        HTTP.Body.json(JSON.self)
    }
}

extension BlueskyContracts1.App.Bsky.Contact.SendNotification: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.contact.sendNotification"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Contact.Request.SendNotification.self)
    }
}

extension BlueskyContracts1.App.Bsky.Contact.StartPhoneVerification: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.contact.startPhoneVerification"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Contact.Request.StartPhoneVerification.self)
    }
}

extension BlueskyContracts1.App.Bsky.Contact.VerifyPhone: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.contact.verifyPhone"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Contact.Request.VerifyPhone.self)
    }
}

extension BlueskyContracts1.App.Bsky.Contact {
    public enum Request {}
}

extension BlueskyContracts1.App.Bsky.Contact.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DismissMatch: Hashable, Sendable, JSON.Coded {
        public var subject: Coder::Coder.Text<W3C.DID>

        public init(subject: Coder::Coder.Text<W3C.DID>) {
            self.subject = subject
        }
    }
}

extension BlueskyContracts1.App.Bsky.Contact.Request {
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

extension BlueskyContracts1.App.Bsky.Contact.Request {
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

extension BlueskyContracts1.App.Bsky.Contact.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendNotification: Hashable, Sendable, JSON.Coded {
        public var from: Coder::Coder.Text<W3C.DID>
        public var to: Coder::Coder.Text<W3C.DID>

        public init(from: Coder::Coder.Text<W3C.DID>, to: Coder::Coder.Text<W3C.DID>) {
            self.from = from
            self.to = to
        }
    }
}

extension BlueskyContracts1.App.Bsky.Contact.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartPhoneVerification: Hashable, Sendable, JSON.Coded {
        public var phone: String

        public init(phone: String) {
            self.phone = phone
        }
    }
}

extension BlueskyContracts1.App.Bsky.Contact.Request {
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

extension BlueskyContracts1.App.Bsky.Contact {
    public enum Reply {}
}

extension BlueskyContracts1.App.Bsky.Contact.Reply {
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

extension BlueskyContracts1.App.Bsky.Contact.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSyncStatus: Hashable, Sendable, JSON.Coded {
        @Named("syncStatus")
        public var syncStatus: Bluesky.AppBskyContactDefsSyncStatus?

        public init(syncStatus: Bluesky.AppBskyContactDefsSyncStatus? = nil) {
            self.syncStatus = syncStatus
        }
    }
}

extension BlueskyContracts1.App.Bsky.Contact.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportContacts: Hashable, Sendable, JSON.Coded {
        @Named("matchesAndContactIndexes")
        public var matchesAndContactIndexes: [Bluesky.AppBskyContactDefsMatchAndContactIndex]

        public init(matchesAndContactIndexes: [Bluesky.AppBskyContactDefsMatchAndContactIndex]) {
            self.matchesAndContactIndexes = matchesAndContactIndexes
        }
    }
}

extension BlueskyContracts1.App.Bsky.Contact.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerifyPhone: Hashable, Sendable, JSON.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}
