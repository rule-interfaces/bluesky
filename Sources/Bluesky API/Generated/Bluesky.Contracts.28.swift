public import Bluesky
public import Bluesky_API_Contracts_2
public import Bluesky_Types
public import Coder
public import W3C_DID

extension Bluesky.Path.Com.Atproto {
    public struct Label: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Com.Atproto {
    public var label: Bluesky.Path.Com.Atproto.Label { .init(contract: contract) }
}

extension Bluesky.Path.Com.Atproto.Label {
    public func queryLabels(
        uriPatterns: [String],
        sources: [Coder::Coder.Text<W3C.DID>]? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Label.Reply.QueryLabels {
        try await self.contract.com.atproto.label.queryLabels(BlueskyContracts2.Com.Atproto.Label.Request.QueryLabelsQuery(uriPatterns: uriPatterns, sources: sources, limit: limit, cursor: cursor))
    }
}
