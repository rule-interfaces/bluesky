public import Bluesky
public import Bluesky_Types
public import Bluesky_Types_1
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

extension BlueskyContracts3.Tools.Ozone {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Set: BlueskyContracts3.Tools.Ozone.Set.Interface, Sendable {
        public protocol Interface {
            func addValues(_ request: BlueskyContracts3.Tools.Ozone.Set.Request.AddValues) async throws(Bluesky.Failure)
            func deleteSet(_ request: BlueskyContracts3.Tools.Ozone.Set.Request.DeleteSet) async throws(Bluesky.Failure) -> JSON
            func deleteValues(_ request: BlueskyContracts3.Tools.Ozone.Set.Request.DeleteValues) async throws(Bluesky.Failure)
            func getValues(_ query: BlueskyContracts3.Tools.Ozone.Set.Request.GetValuesQuery) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Set.Reply.GetValues
            func querySets(_ query: BlueskyContracts3.Tools.Ozone.Set.Request.QuerySetsQuery) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Set.Reply.QuerySets
            func upsertSet(_ request: BlueskyContracts3.Tools.Ozone.Set.Request.UpsertSet) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneSetDefsSetView
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Set: HTTP.Interface {}

extension BlueskyContracts3.Tools.Ozone.Set.AddValues: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.set.addValues"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Set.Request.AddValues.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Set.DeleteSet: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.set.deleteSet"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Set.Request.DeleteSet.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Set.DeleteValues: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.set.deleteValues"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Set.Request.DeleteValues.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Set.GetValues: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.set.getValues"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Set.Request.GetValuesQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Set.QuerySets: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.set.querySets"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Set.Request.QuerySetsQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Set.UpsertSet: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.set.upsertSet"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Set.Request.UpsertSet.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Set {
    public enum Request {}
}

extension BlueskyContracts3.Tools.Ozone.Set.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddValues: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var values: [String]

        public init(name: String, values: [String]) {
            self.name = name
            self.values = values
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Set.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteSet: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Set.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteValues: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var values: [String]

        public init(name: String, values: [String]) {
            self.name = name
            self.values = values
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Set.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetValuesQuery: Hashable, Sendable, Form.Coded {
        public var name: String
        public var limit: Int64?
        public var cursor: String?

        public init(name: String, limit: Int64? = nil, cursor: String? = nil) {
            self.name = name
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Set.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct QuerySetsQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?
        @Named("namePrefix")
        public var namePrefix: String?
        @Named("sortBy")
        public var sortBy: BlueskyContracts3.Tools.Ozone.Set.Request.QuerySetsQuery.SortBy?
        @Named("sortDirection")
        public var sortDirection: BlueskyContracts3.Tools.Ozone.Set.Request.QuerySetsQuery.SortDirection?

        public init(
            limit: Int64? = nil,
            cursor: String? = nil,
            namePrefix: String? = nil,
            sortBy: BlueskyContracts3.Tools.Ozone.Set.Request.QuerySetsQuery.SortBy? = nil,
            sortDirection: BlueskyContracts3.Tools.Ozone.Set.Request.QuerySetsQuery.SortDirection? = nil
        ) {
            self.limit = limit
            self.cursor = cursor
            self.namePrefix = namePrefix
            self.sortBy = sortBy
            self.sortDirection = sortDirection
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Set.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertSet: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?

        public init(name: String, description: String? = nil) {
            self.name = name
            self.description = description
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Set {
    public enum Reply {}
}

extension BlueskyContracts3.Tools.Ozone.Set.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetValues: Hashable, Sendable, JSON.Coded {
        public var set: Bluesky.ToolsOzoneSetDefsSetView
        public var values: [String]
        public var cursor: String?

        public init(set: Bluesky.ToolsOzoneSetDefsSetView, values: [String], cursor: String? = nil) {
            self.set = set
            self.values = values
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Set.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuerySets: Hashable, Sendable, JSON.Coded {
        public var sets: [Bluesky.ToolsOzoneSetDefsSetView]
        public var cursor: String?

        public init(sets: [Bluesky.ToolsOzoneSetDefsSetView], cursor: String? = nil) {
            self.sets = sets
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Set.Request.QuerySetsQuery.SortBy {
    public var description: String { rawValue }
}

extension BlueskyContracts3.Tools.Ozone.Set.Request.QuerySetsQuery.SortDirection {
    public var description: String { rawValue }
}

extension BlueskyContracts3.Tools.Ozone.Set.Request.QuerySetsQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt
        case updatedAt
    }
}

extension BlueskyContracts3.Tools.Ozone.Set.Request.QuerySetsQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
