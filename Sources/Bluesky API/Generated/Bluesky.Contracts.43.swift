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

extension Bluesky.API.Tools.Ozone {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Set: Set.Interface, Sendable {
        public protocol Interface {
            func addValues(_ request: Bluesky.API.Tools.Ozone.Set.Request.AddValues) async throws(Bluesky.Failure)
            func deleteSet(_ request: Bluesky.API.Tools.Ozone.Set.Request.DeleteSet) async throws(Bluesky.Failure) -> JSON
            func deleteValues(_ request: Bluesky.API.Tools.Ozone.Set.Request.DeleteValues) async throws(Bluesky.Failure)
            func getValues(_ query: Bluesky.API.Tools.Ozone.Set.Request.GetValuesQuery) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Set.Reply.GetValues
            func querySets(_ query: Bluesky.API.Tools.Ozone.Set.Request.QuerySetsQuery) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Set.Reply.QuerySets
            func upsertSet(_ request: Bluesky.API.Tools.Ozone.Set.Request.UpsertSet) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneSetDefsSetView
        }
    }
}

extension Bluesky.API.Tools.Ozone.Set: HTTP.Interface {}

extension Bluesky.API.Tools.Ozone.Set.AddValues: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.set.addValues"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Set.Request.AddValues.self)
    }
}

extension Bluesky.API.Tools.Ozone.Set.DeleteSet: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.set.deleteSet"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Set.Request.DeleteSet.self)
    }
}

extension Bluesky.API.Tools.Ozone.Set.DeleteValues: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.set.deleteValues"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Set.Request.DeleteValues.self)
    }
}

extension Bluesky.API.Tools.Ozone.Set.GetValues: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.set.getValues"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Set.Request.GetValuesQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Set.QuerySets: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.set.querySets"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Set.Request.QuerySetsQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Set.UpsertSet: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.set.upsertSet"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Set.Request.UpsertSet.self)
    }
}

extension Bluesky.API.Tools.Ozone.Set {
    public enum Request {}
}

extension Bluesky.API.Tools.Ozone.Set.Request {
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

extension Bluesky.API.Tools.Ozone.Set.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteSet: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Bluesky.API.Tools.Ozone.Set.Request {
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

extension Bluesky.API.Tools.Ozone.Set.Request {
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

extension Bluesky.API.Tools.Ozone.Set.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct QuerySetsQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?
        @Named("namePrefix")
        public var namePrefix: String?
        @Named("sortBy")
        public var sortBy: Bluesky.API.Tools.Ozone.Set.Request.QuerySetsQuery.SortBy?
        @Named("sortDirection")
        public var sortDirection: Bluesky.API.Tools.Ozone.Set.Request.QuerySetsQuery.SortDirection?

        public init(
            limit: Int64? = nil,
            cursor: String? = nil,
            namePrefix: String? = nil,
            sortBy: Bluesky.API.Tools.Ozone.Set.Request.QuerySetsQuery.SortBy? = nil,
            sortDirection: Bluesky.API.Tools.Ozone.Set.Request.QuerySetsQuery.SortDirection? = nil
        ) {
            self.limit = limit
            self.cursor = cursor
            self.namePrefix = namePrefix
            self.sortBy = sortBy
            self.sortDirection = sortDirection
        }
    }
}

extension Bluesky.API.Tools.Ozone.Set.Request {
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

extension Bluesky.API.Tools.Ozone.Set {
    public enum Reply {}
}

extension Bluesky.API.Tools.Ozone.Set.Reply {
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

extension Bluesky.API.Tools.Ozone.Set.Reply {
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

extension Bluesky.API.Tools.Ozone.Set.Request.QuerySetsQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded {
        case name
        case createdAt
        case updatedAt
    }
}

extension Bluesky.API.Tools.Ozone.Set.Request.QuerySetsQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}
