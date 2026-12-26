public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_Form
import Bluesky_AT_Protocol_JSON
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
    public struct Graph: Graph.Interface, Sendable {
        public protocol Interface {
            func getActorStarterPacks(
                _ query: BlueskyContracts1.App.Bsky.Graph.Request.GetActorStarterPacksQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetActorStarterPacks
            func getBlocks(_ query: BlueskyContracts1.App.Bsky.Graph.Request.GetBlocksQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetBlocks
            func getFollowers(_ query: BlueskyContracts1.App.Bsky.Graph.Request.GetFollowersQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetFollowers
            func getFollows(_ query: BlueskyContracts1.App.Bsky.Graph.Request.GetFollowsQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetFollows
            func getKnownFollowers(_ query: BlueskyContracts1.App.Bsky.Graph.Request.GetKnownFollowersQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetKnownFollowers
            func getList(_ query: BlueskyContracts1.App.Bsky.Graph.Request.GetListQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetList
            func getListBlocks(_ query: BlueskyContracts1.App.Bsky.Graph.Request.GetListBlocksQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetListBlocks
            func getListMutes(_ query: BlueskyContracts1.App.Bsky.Graph.Request.GetListMutesQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetListMutes
            func getLists(_ query: BlueskyContracts1.App.Bsky.Graph.Request.GetListsQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetLists
            func getListsWithMembership(
                _ query: BlueskyContracts1.App.Bsky.Graph.Request.GetListsWithMembershipQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetListsWithMembership
            func getMutes(_ query: BlueskyContracts1.App.Bsky.Graph.Request.GetMutesQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetMutes
            func getRelationships(_ query: BlueskyContracts1.App.Bsky.Graph.Request.GetRelationshipsQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetRelationships
            func getStarterPack(_ query: BlueskyContracts1.App.Bsky.Graph.Request.GetStarterPackQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetStarterPack
            func getStarterPacks(_ query: BlueskyContracts1.App.Bsky.Graph.Request.GetStarterPacksQuery) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetStarterPacks
            func getStarterPacksWithMembership(
                _ query: BlueskyContracts1.App.Bsky.Graph.Request.GetStarterPacksWithMembershipQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetStarterPacksWithMembership
            func getSuggestedFollowsByActor(
                _ query: BlueskyContracts1.App.Bsky.Graph.Request.GetSuggestedFollowsByActorQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetSuggestedFollowsByActor
            func muteActor(_ request: BlueskyContracts1.App.Bsky.Graph.Request.MuteActor) async throws(Bluesky.Failure)
            func muteActorList(_ request: BlueskyContracts1.App.Bsky.Graph.Request.MuteActorList) async throws(Bluesky.Failure)
            func muteThread(_ request: BlueskyContracts1.App.Bsky.Graph.Request.MuteThread) async throws(Bluesky.Failure)
            func searchStarterPacks(
                _ query: BlueskyContracts1.App.Bsky.Graph.Request.SearchStarterPacksQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.SearchStarterPacks
            func searchStarterPacksV2(
                _ query: BlueskyContracts1.App.Bsky.Graph.Request.SearchStarterPacksV2Query
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.SearchStarterPacksV2
            func unmuteActor(_ request: BlueskyContracts1.App.Bsky.Graph.Request.UnmuteActor) async throws(Bluesky.Failure)
            func unmuteActorList(_ request: BlueskyContracts1.App.Bsky.Graph.Request.UnmuteActorList) async throws(Bluesky.Failure)
            func unmuteThread(_ request: BlueskyContracts1.App.Bsky.Graph.Request.UnmuteThread) async throws(Bluesky.Failure)
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph: HTTP.Interface {}

extension BlueskyContracts1.App.Bsky.Graph.GetActorStarterPacks: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.graph.getActorStarterPacks"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Graph.Request.GetActorStarterPacksQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Graph.GetBlocks: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.graph.getBlocks"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Graph.Request.GetBlocksQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Graph.GetFollowers: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.graph.getFollowers"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Graph.Request.GetFollowersQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Graph.GetFollows: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.graph.getFollows"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Graph.Request.GetFollowsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Graph.GetKnownFollowers: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.graph.getKnownFollowers"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Graph.Request.GetKnownFollowersQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Graph.GetList: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.graph.getList"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Graph.Request.GetListQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Graph.GetListBlocks: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.graph.getListBlocks"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Graph.Request.GetListBlocksQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Graph.GetListMutes: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.graph.getListMutes"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Graph.Request.GetListMutesQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Graph.GetLists: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.graph.getLists"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Graph.Request.GetListsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Graph.GetListsWithMembership: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.graph.getListsWithMembership"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Graph.Request.GetListsWithMembershipQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Graph.GetMutes: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.graph.getMutes"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Graph.Request.GetMutesQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Graph.GetRelationships: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.graph.getRelationships"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Graph.Request.GetRelationshipsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Graph.GetStarterPack: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.graph.getStarterPack"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Graph.Request.GetStarterPackQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Graph.GetStarterPacks: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.graph.getStarterPacks"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Graph.Request.GetStarterPacksQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Graph.GetStarterPacksWithMembership: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.graph.getStarterPacksWithMembership"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Graph.Request.GetStarterPacksWithMembershipQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Graph.GetSuggestedFollowsByActor: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.graph.getSuggestedFollowsByActor"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Graph.Request.GetSuggestedFollowsByActorQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Graph.MuteActor: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.graph.muteActor"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Graph.Request.MuteActor.self)
    }
}

extension BlueskyContracts1.App.Bsky.Graph.MuteActorList: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.graph.muteActorList"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Graph.Request.MuteActorList.self)
    }
}

extension BlueskyContracts1.App.Bsky.Graph.MuteThread: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.graph.muteThread"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Graph.Request.MuteThread.self)
    }
}

extension BlueskyContracts1.App.Bsky.Graph.SearchStarterPacks: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.graph.searchStarterPacks"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Graph.Request.SearchStarterPacksQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Graph.SearchStarterPacksV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.graph.searchStarterPacksV2"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Graph.Request.SearchStarterPacksV2Query.self)
    }
}

extension BlueskyContracts1.App.Bsky.Graph.UnmuteActor: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.graph.unmuteActor"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Graph.Request.UnmuteActor.self)
    }
}

extension BlueskyContracts1.App.Bsky.Graph.UnmuteActorList: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.graph.unmuteActorList"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Graph.Request.UnmuteActorList.self)
    }
}

extension BlueskyContracts1.App.Bsky.Graph.UnmuteThread: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.graph.unmuteThread"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Graph.Request.UnmuteThread.self)
    }
}

extension BlueskyContracts1.App.Bsky.Graph {
    public enum Request {}
}

extension BlueskyContracts1.App.Bsky.Graph.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetActorStarterPacksQuery: Hashable, Sendable, Form.Coded {
        public var actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>
        public var limit: Int64?
        public var cursor: String?

        public init(actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>, limit: Int64? = nil, cursor: String? = nil) {
            self.actor = actor
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetBlocksQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetFollowersQuery: Hashable, Sendable, Form.Coded {
        public var actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>
        public var limit: Int64?
        public var cursor: String?
        public var sort: String?

        public init(actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>, limit: Int64? = nil, cursor: String? = nil, sort: String? = nil) {
            self.actor = actor
            self.limit = limit
            self.cursor = cursor
            self.sort = sort
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetFollowsQuery: Hashable, Sendable, Form.Coded {
        public var actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>
        public var limit: Int64?
        public var cursor: String?
        public var sort: String?

        public init(actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>, limit: Int64? = nil, cursor: String? = nil, sort: String? = nil) {
            self.actor = actor
            self.limit = limit
            self.cursor = cursor
            self.sort = sort
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetKnownFollowersQuery: Hashable, Sendable, Form.Coded {
        public var actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>
        public var limit: Int64?
        public var cursor: String?

        public init(actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>, limit: Int64? = nil, cursor: String? = nil) {
            self.actor = actor
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetListQuery: Hashable, Sendable, Form.Coded {
        public var list: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var limit: Int64?
        public var cursor: String?

        public init(list: Coder::Coder.Text<Bluesky.ATProtocol.URI>, limit: Int64? = nil, cursor: String? = nil) {
            self.list = list
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetListBlocksQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetListMutesQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetListsQuery: Hashable, Sendable, Form.Coded {
        public var actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>
        public var limit: Int64?
        public var cursor: String?
        public var purposes: [String]?

        public init(actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>, limit: Int64? = nil, cursor: String? = nil, purposes: [String]? = nil) {
            self.actor = actor
            self.limit = limit
            self.cursor = cursor
            self.purposes = purposes
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetListsWithMembershipQuery: Hashable, Sendable, Form.Coded {
        public var actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>
        public var limit: Int64?
        public var cursor: String?
        public var purposes: [String]?

        public init(actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>, limit: Int64? = nil, cursor: String? = nil, purposes: [String]? = nil) {
            self.actor = actor
            self.limit = limit
            self.cursor = cursor
            self.purposes = purposes
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetMutesQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRelationshipsQuery: Hashable, Sendable, Form.Coded {
        public var actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>
        public var others: [Coder::Coder.Text<Bluesky.ATProtocol.Identifier>]?

        public init(actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>, others: [Coder::Coder.Text<Bluesky.ATProtocol.Identifier>]? = nil) {
            self.actor = actor
            self.others = others
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetStarterPackQuery: Hashable, Sendable, Form.Coded {
        @Named("starterPack")
        public var starterPack: Coder::Coder.Text<Bluesky.ATProtocol.URI>

        public init(starterPack: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.starterPack = starterPack
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetStarterPacksQuery: Hashable, Sendable, Form.Coded {
        public var uris: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]

        public init(uris: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]) {
            self.uris = uris
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetStarterPacksWithMembershipQuery: Hashable, Sendable, Form.Coded {
        public var actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>
        public var limit: Int64?
        public var cursor: String?

        public init(actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>, limit: Int64? = nil, cursor: String? = nil) {
            self.actor = actor
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuggestedFollowsByActorQuery: Hashable, Sendable, Form.Coded {
        public var actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>

        public init(actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>) {
            self.actor = actor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MuteActor: Hashable, Sendable, JSON.Coded {
        public var actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>
        @Named("onlyReposts")
        public var onlyReposts: Bool?
        @Named("onlyQuoteposts")
        public var onlyQuoteposts: Bool?

        public init(actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>, onlyReposts: Bool? = nil, onlyQuoteposts: Bool? = nil) {
            self.actor = actor
            self.onlyReposts = onlyReposts
            self.onlyQuoteposts = onlyQuoteposts
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MuteActorList: Hashable, Sendable, JSON.Coded {
        public var list: Coder::Coder.Text<Bluesky.ATProtocol.URI>

        public init(list: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.list = list
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MuteThread: Hashable, Sendable, JSON.Coded {
        public var root: Coder::Coder.Text<Bluesky.ATProtocol.URI>

        public init(root: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.root = root
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchStarterPacksQuery: Hashable, Sendable, Form.Coded {
        public var q: String
        public var limit: Int64?
        public var cursor: String?

        public init(q: String, limit: Int64? = nil, cursor: String? = nil) {
            self.q = q
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchStarterPacksV2Query: Hashable, Sendable, Form.Coded {
        public var q: String
        public var limit: Int64?
        public var cursor: String?

        public init(q: String, limit: Int64? = nil, cursor: String? = nil) {
            self.q = q
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnmuteActor: Hashable, Sendable, JSON.Coded {
        public var actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>

        public init(actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>) {
            self.actor = actor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnmuteActorList: Hashable, Sendable, JSON.Coded {
        public var list: Coder::Coder.Text<Bluesky.ATProtocol.URI>

        public init(list: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.list = list
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnmuteThread: Hashable, Sendable, JSON.Coded {
        public var root: Coder::Coder.Text<Bluesky.ATProtocol.URI>

        public init(root: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.root = root
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph {
    public enum Reply {}
}

extension BlueskyContracts1.App.Bsky.Graph.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetActorStarterPacks: Hashable, Sendable, JSON.Coded {
        @Named("starterPacks")
        public var starterPacks: [Bluesky.AppBskyGraphDefsStarterPackViewBasic]
        public var cursor: String?

        public init(starterPacks: [Bluesky.AppBskyGraphDefsStarterPackViewBasic], cursor: String? = nil) {
            self.starterPacks = starterPacks
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetBlocks: Hashable, Sendable, JSON.Coded {
        public var blocks: [Bluesky.AppBskyActorDefsProfileView]
        public var cursor: String?

        public init(blocks: [Bluesky.AppBskyActorDefsProfileView], cursor: String? = nil) {
            self.blocks = blocks
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFollowers: Hashable, Sendable, JSON.Coded {
        public var subject: Bluesky.AppBskyActorDefsProfileView
        public var followers: [Bluesky.AppBskyActorDefsProfileView]
        public var cursor: String?

        public init(subject: Bluesky.AppBskyActorDefsProfileView, followers: [Bluesky.AppBskyActorDefsProfileView], cursor: String? = nil) {
            self.subject = subject
            self.followers = followers
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFollows: Hashable, Sendable, JSON.Coded {
        public var subject: Bluesky.AppBskyActorDefsProfileView
        public var follows: [Bluesky.AppBskyActorDefsProfileView]
        public var cursor: String?

        public init(subject: Bluesky.AppBskyActorDefsProfileView, follows: [Bluesky.AppBskyActorDefsProfileView], cursor: String? = nil) {
            self.subject = subject
            self.follows = follows
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetKnownFollowers: Hashable, Sendable, JSON.Coded {
        public var subject: Bluesky.AppBskyActorDefsProfileView
        public var followers: [Bluesky.AppBskyActorDefsProfileView]
        public var cursor: String?

        public init(subject: Bluesky.AppBskyActorDefsProfileView, followers: [Bluesky.AppBskyActorDefsProfileView], cursor: String? = nil) {
            self.subject = subject
            self.followers = followers
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetList: Hashable, Sendable, JSON.Coded {
        public var list: Bluesky.AppBskyGraphDefsListView
        public var items: [Bluesky.AppBskyGraphDefsListItemView]
        public var cursor: String?

        public init(list: Bluesky.AppBskyGraphDefsListView, items: [Bluesky.AppBskyGraphDefsListItemView], cursor: String? = nil) {
            self.list = list
            self.items = items
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetListBlocks: Hashable, Sendable, JSON.Coded {
        public var lists: [Bluesky.AppBskyGraphDefsListView]
        public var cursor: String?

        public init(lists: [Bluesky.AppBskyGraphDefsListView], cursor: String? = nil) {
            self.lists = lists
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetListMutes: Hashable, Sendable, JSON.Coded {
        public var lists: [Bluesky.AppBskyGraphDefsListView]
        public var cursor: String?

        public init(lists: [Bluesky.AppBskyGraphDefsListView], cursor: String? = nil) {
            self.lists = lists
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLists: Hashable, Sendable, JSON.Coded {
        public var lists: [Bluesky.AppBskyGraphDefsListView]
        public var cursor: String?

        public init(lists: [Bluesky.AppBskyGraphDefsListView], cursor: String? = nil) {
            self.lists = lists
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetListsWithMembership: Hashable, Sendable, JSON.Coded {
        @Named("listsWithMembership")
        public var listsWithMembership: [Bluesky.AppBskyGraphGetListsWithMembershipListWithMembership]
        public var cursor: String?

        public init(listsWithMembership: [Bluesky.AppBskyGraphGetListsWithMembershipListWithMembership], cursor: String? = nil) {
            self.listsWithMembership = listsWithMembership
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMutes: Hashable, Sendable, JSON.Coded {
        public var mutes: [Bluesky.AppBskyActorDefsProfileView]
        public var cursor: String?

        public init(mutes: [Bluesky.AppBskyActorDefsProfileView], cursor: String? = nil) {
            self.mutes = mutes
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRelationships: Hashable, Sendable, JSON.Coded {
        public var relationships: [BlueskyContracts1.App.Bsky.Graph.Reply.GetRelationships.Relationships]
        public var actor: Coder::Coder.Text<W3C.DID>?

        public init(relationships: [BlueskyContracts1.App.Bsky.Graph.Reply.GetRelationships.Relationships], actor: Coder::Coder.Text<W3C.DID>? = nil) {
            self.relationships = relationships
            self.actor = actor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetStarterPack: Hashable, Sendable, JSON.Coded {
        @Named("starterPack")
        public var starterPack: Bluesky.AppBskyGraphDefsStarterPackView

        public init(starterPack: Bluesky.AppBskyGraphDefsStarterPackView) {
            self.starterPack = starterPack
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetStarterPacks: Hashable, Sendable, JSON.Coded {
        @Named("starterPacks")
        public var starterPacks: [Bluesky.AppBskyGraphDefsStarterPackViewBasic]

        public init(starterPacks: [Bluesky.AppBskyGraphDefsStarterPackViewBasic]) {
            self.starterPacks = starterPacks
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetStarterPacksWithMembership: Hashable, Sendable, JSON.Coded {
        @Named("starterPacksWithMembership")
        public var starterPacksWithMembership: [Bluesky.AppBskyGraphGetStarterPacksWithMembershipStarterPackWithMembership]
        public var cursor: String?

        public init(starterPacksWithMembership: [Bluesky.AppBskyGraphGetStarterPacksWithMembershipStarterPackWithMembership], cursor: String? = nil) {
            self.starterPacksWithMembership = starterPacksWithMembership
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuggestedFollowsByActor: Hashable, Sendable, JSON.Coded {
        public var suggestions: [Bluesky.AppBskyActorDefsProfileView]
        @Named("recIdStr")
        public var recIdStr: String?
        @Named("isFallback")
        public var isFallback: Bool?
        @Named("recId")
        public var recId: Int64?

        public init(suggestions: [Bluesky.AppBskyActorDefsProfileView], recIdStr: String? = nil, isFallback: Bool? = nil, recId: Int64? = nil) {
            self.suggestions = suggestions
            self.recIdStr = recIdStr
            self.isFallback = isFallback
            self.recId = recId
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchStarterPacks: Hashable, Sendable, JSON.Coded {
        @Named("starterPacks")
        public var starterPacks: [Bluesky.AppBskyGraphDefsStarterPackViewBasic]
        public var cursor: String?

        public init(starterPacks: [Bluesky.AppBskyGraphDefsStarterPackViewBasic], cursor: String? = nil) {
            self.starterPacks = starterPacks
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchStarterPacksV2: Hashable, Sendable, JSON.Coded {
        @Named("starterPacks")
        public var starterPacks: [Bluesky.AppBskyGraphDefsStarterPackView]
        public var cursor: String?
        @Named("hitsTotal")
        public var hitsTotal: Int64?

        public init(starterPacks: [Bluesky.AppBskyGraphDefsStarterPackView], cursor: String? = nil, hitsTotal: Int64? = nil) {
            self.starterPacks = starterPacks
            self.cursor = cursor
            self.hitsTotal = hitsTotal
        }
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Reply.GetRelationships.Relationships {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("app.bsky.graph.defs#notFoundActor") && json["notFound"] == .bool(true) {
                    return .appBskyGraphDefsNotFoundActor(try Bluesky.AppBskyGraphDefsNotFoundActor.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.graph.defs#relationship") {
                    return .appBskyGraphDefsRelationship(try Bluesky.AppBskyGraphDefsRelationship.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appBskyGraphDefsRelationship(let value): try Bluesky.AppBskyGraphDefsRelationship.coder.json(value)
                case .appBskyGraphDefsNotFoundActor(let value): try Bluesky.AppBskyGraphDefsNotFoundActor.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BlueskyContracts1.App.Bsky.Graph.Reply.GetRelationships {
    public enum Relationships: Hashable, Sendable, JSON.Coded {
        indirect case appBskyGraphDefsRelationship(Bluesky.AppBskyGraphDefsRelationship)
        indirect case appBskyGraphDefsNotFoundActor(Bluesky.AppBskyGraphDefsNotFoundActor)
        case other(JSON)
    }
}
