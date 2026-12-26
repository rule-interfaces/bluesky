public import Bluesky
public import Bluesky_API_Contracts_1
public import Bluesky_Types
public import Coder
public import W3C_DID

extension Bluesky.Path.App.Bsky {
    public struct Labeler: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.App.Bsky {
    public var labeler: Bluesky.Path.App.Bsky.Labeler { .init(contract: contract) }
}

extension Bluesky.Path.App.Bsky.Labeler {
    public func getServices(dids: [Coder::Coder.Text<W3C.DID>], detailed: Bool? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Labeler.Reply.GetServices {
        try await self.contract.app.bsky.labeler.getServices(BlueskyContracts1.App.Bsky.Labeler.Request.GetServicesQuery(dids: dids, detailed: detailed))
    }
}
