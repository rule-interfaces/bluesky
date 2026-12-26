public import Bluesky
public import Bluesky_API_Contracts_3
public import Bluesky_Types
public import Bluesky_Types_1
public import JSON

extension Bluesky.Path.Tools.Ozone {
    public struct Set: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Tools.Ozone {
    public var set: Bluesky.Path.Tools.Ozone.Set { .init(contract: contract) }
}

extension Bluesky.Path.Tools.Ozone.Set {
    public func addValues(name: String, values: [String]) async throws(Bluesky.Failure) {
        try await self.contract.tools.ozone.set.addValues(BlueskyContracts3.Tools.Ozone.Set.Request.AddValues(name: name, values: values))
    }

    public func deleteSet(name: String) async throws(Bluesky.Failure) -> JSON { try await self.contract.tools.ozone.set.deleteSet(BlueskyContracts3.Tools.Ozone.Set.Request.DeleteSet(name: name)) }

    public func deleteValues(name: String, values: [String]) async throws(Bluesky.Failure) {
        try await self.contract.tools.ozone.set.deleteValues(BlueskyContracts3.Tools.Ozone.Set.Request.DeleteValues(name: name, values: values))
    }

    public func getValues(name: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Set.Reply.GetValues {
        try await self.contract.tools.ozone.set.getValues(BlueskyContracts3.Tools.Ozone.Set.Request.GetValuesQuery(name: name, limit: limit, cursor: cursor))
    }

    public func querySets(
        limit: Int64? = nil,
        cursor: String? = nil,
        namePrefix: String? = nil,
        sortBy: BlueskyContracts3.Tools.Ozone.Set.Request.QuerySetsQuery.SortBy? = nil,
        sortDirection: BlueskyContracts3.Tools.Ozone.Set.Request.QuerySetsQuery.SortDirection? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Set.Reply.QuerySets {
        try await self.contract.tools.ozone.set.querySets(
            BlueskyContracts3.Tools.Ozone.Set.Request.QuerySetsQuery(limit: limit, cursor: cursor, namePrefix: namePrefix, sortBy: sortBy, sortDirection: sortDirection)
        )
    }

    public func upsertSet(name: String, description: String? = nil) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneSetDefsSetView {
        try await self.contract.tools.ozone.set.upsertSet(BlueskyContracts3.Tools.Ozone.Set.Request.UpsertSet(name: name, description: description))
    }
}
