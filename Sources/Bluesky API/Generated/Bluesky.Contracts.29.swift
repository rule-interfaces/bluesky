public import Bluesky
public import Bluesky_API_Contracts_2
public import Bluesky_AT_Protocol
public import Bluesky_Types
public import Coder

extension Bluesky.Path.Com.Atproto {
    public struct Lexicon: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Com.Atproto {
    public var lexicon: Bluesky.Path.Com.Atproto.Lexicon { .init(contract: contract) }
}

extension Bluesky.Path.Com.Atproto.Lexicon {
    public func resolveLexicon(nsid: Coder::Coder.Text<Bluesky.ATProtocol.NSID>) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Lexicon.Reply.ResolveLexicon {
        try await self.contract.com.atproto.lexicon.resolveLexicon(BlueskyContracts2.Com.Atproto.Lexicon.Request.ResolveLexiconQuery(nsid: nsid))
    }
}
