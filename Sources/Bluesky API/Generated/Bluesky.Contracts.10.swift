public import Bluesky
public import Bluesky_API_Contracts_1
public import Bluesky_AT_Protocol
public import Bluesky_Types
public import Coder
public import IETF_RFC_3986

extension Bluesky.Path.App.Bsky {
    public struct Embed: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.App.Bsky {
    public var embed: Bluesky.Path.App.Bsky.Embed { .init(contract: contract) }
}

extension Bluesky.Path.App.Bsky.Embed {
    public func getEmbedExternalView(
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        canonicalUri: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil,
        uris: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.EmbedValue.Reply.GetEmbedExternalView {
        try await self.contract.app.bsky.embedValue.getEmbedExternalView(BlueskyContracts1.App.Bsky.EmbedValue.Request.GetEmbedExternalViewQuery(url: url, canonicalUri: canonicalUri, uris: uris))
    }
}
