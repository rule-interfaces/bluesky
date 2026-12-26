public import Bluesky
public import Bluesky_API_Contracts_2
public import Bluesky_AT_Protocol
public import Bluesky_Types
public import Coder
public import IETF_RFC_3986
public import W3C_DID

extension Bluesky.Path.Com.Atproto {
    public struct Managedspace: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Com.Atproto {
    public var managedspace: Bluesky.Path.Com.Atproto.Managedspace { .init(contract: contract) }
}

extension Bluesky.Path.Com.Atproto.Managedspace {
    public func checkAccess(
        space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
        repo: Coder::Coder.Text<W3C.DID>? = nil,
        clientId: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Managedspace.Reply.CheckAccess {
        try await self.contract.com.atproto.managedspace.checkAccess(BlueskyContracts2.Com.Atproto.Managedspace.Request.CheckAccessQuery(space: space, repo: repo, clientId: clientId))
    }
}
