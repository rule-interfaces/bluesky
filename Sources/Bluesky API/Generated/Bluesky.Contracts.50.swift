public import Bluesky
public import Bluesky_API_Contracts_3
public import Bluesky_Types
public import Coder
public import W3C_DID

extension Bluesky.Path.Tools.Ozone {
    public struct Signature: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Tools.Ozone {
    public var signature: Bluesky.Path.Tools.Ozone.Signature { .init(contract: contract) }
}

extension Bluesky.Path.Tools.Ozone.Signature {
    public func findCorrelation(dids: [Coder::Coder.Text<W3C.DID>]) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Signature.Reply.FindCorrelation {
        try await self.contract.tools.ozone.signature.findCorrelation(BlueskyContracts3.Tools.Ozone.Signature.Request.FindCorrelationQuery(dids: dids))
    }

    public func findRelatedAccounts(
        did: Coder::Coder.Text<W3C.DID>,
        cursor: String? = nil,
        limit: Int64? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Signature.Reply.FindRelatedAccounts {
        try await self.contract.tools.ozone.signature.findRelatedAccounts(BlueskyContracts3.Tools.Ozone.Signature.Request.FindRelatedAccountsQuery(did: did, cursor: cursor, limit: limit))
    }

    public func searchAccounts(values: [String], cursor: String? = nil, limit: Int64? = nil) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Signature.Reply.SearchAccounts {
        try await self.contract.tools.ozone.signature.searchAccounts(BlueskyContracts3.Tools.Ozone.Signature.Request.SearchAccountsQuery(values: values, cursor: cursor, limit: limit))
    }
}
