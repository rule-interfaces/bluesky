public import Bluesky
public import Bluesky_API_Contracts_3
public import Bluesky_Types
public import Coder
public import W3C_DID

extension Bluesky.Path.Tools.Ozone {
    public struct Hosting: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Tools.Ozone {
    public var hosting: Bluesky.Path.Tools.Ozone.Hosting { .init(contract: contract) }
}

extension Bluesky.Path.Tools.Ozone.Hosting {
    public func getAccountHistory(
        did: Coder::Coder.Text<W3C.DID>,
        events: [String]? = nil,
        cursor: String? = nil,
        limit: Int64? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Hosting.Reply.GetAccountHistory {
        try await self.contract.tools.ozone.hosting.getAccountHistory(BlueskyContracts3.Tools.Ozone.Hosting.Request.GetAccountHistoryQuery(did: did, events: events, cursor: cursor, limit: limit))
    }
}
