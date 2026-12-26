public import Bluesky
public import Bluesky_Types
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

extension BlueskyContracts1.App.Bsky {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Labeler: Labeler.Interface, Sendable {
        public protocol Interface {
            func getServices(_ query: BlueskyContracts1.App.Bsky.Labeler.Request.GetServicesQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Labeler.Reply.GetServices
        }
    }
}

extension BlueskyContracts1.App.Bsky.Labeler: HTTP.Interface {}

extension BlueskyContracts1.App.Bsky.Labeler.GetServices: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.labeler.getServices"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Labeler.Request.GetServicesQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Labeler {
    public enum Request {}
}

extension BlueskyContracts1.App.Bsky.Labeler.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetServicesQuery: Hashable, Sendable, Form.Coded {
        public var dids: [Coder::Coder.Text<W3C.DID>]
        public var detailed: Bool?

        public init(dids: [Coder::Coder.Text<W3C.DID>], detailed: Bool? = nil) {
            self.dids = dids
            self.detailed = detailed
        }
    }
}

extension BlueskyContracts1.App.Bsky.Labeler {
    public enum Reply {}
}

extension BlueskyContracts1.App.Bsky.Labeler.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetServices: Hashable, Sendable, JSON.Coded {
        public var views: [BlueskyContracts1.App.Bsky.Labeler.Reply.GetServices.Views]

        public init(views: [BlueskyContracts1.App.Bsky.Labeler.Reply.GetServices.Views]) {
            self.views = views
        }
    }
}

extension BlueskyContracts1.App.Bsky.Labeler.Reply.GetServices.Views {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("app.bsky.labeler.defs#labelerViewDetailed") {
                    return .appBskyLabelerDefsLabelerViewDetailed(try Bluesky.AppBskyLabelerDefsLabelerViewDetailed.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.labeler.defs#labelerView") {
                    return .appBskyLabelerDefsLabelerView(try Bluesky.AppBskyLabelerDefsLabelerView.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appBskyLabelerDefsLabelerView(let value): try Bluesky.AppBskyLabelerDefsLabelerView.coder.json(value)
                case .appBskyLabelerDefsLabelerViewDetailed(let value): try Bluesky.AppBskyLabelerDefsLabelerViewDetailed.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BlueskyContracts1.App.Bsky.Labeler.Reply.GetServices {
    public enum Views: Hashable, Sendable, JSON.Coded {
        indirect case appBskyLabelerDefsLabelerView(Bluesky.AppBskyLabelerDefsLabelerView)
        indirect case appBskyLabelerDefsLabelerViewDetailed(Bluesky.AppBskyLabelerDefsLabelerViewDetailed)
        case other(JSON)
    }
}
