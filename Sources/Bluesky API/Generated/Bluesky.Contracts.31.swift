public import Bluesky
public import Bluesky_API_Contracts_2
public import Bluesky_AT_Protocol
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
public import W3C_DID

extension Bluesky.Path.Com.Atproto {
    public struct Memberspace: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Com.Atproto {
    public var memberspace: Bluesky.Path.Com.Atproto.Memberspace { .init(contract: contract) }
}

extension Bluesky.Path.Com.Atproto.Memberspace {
    public func listMembers(
        space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Memberspace.Reply.ListMembers {
        try await self.contract.com.atproto.memberspace.listMembers(BlueskyContracts2.Com.Atproto.Memberspace.Request.ListMembersQuery(space: space, limit: limit, cursor: cursor))
    }

    public func putMembers(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>, members: [Bluesky.ComAtprotoMemberspaceDefsMember]) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.memberspace.putMembers(BlueskyContracts2.Com.Atproto.Memberspace.Request.PutMembers(space: space, members: members))
    }

    public func removeMembers(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>, dids: [Coder::Coder.Text<W3C.DID>]) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.memberspace.removeMembers(BlueskyContracts2.Com.Atproto.Memberspace.Request.RemoveMembers(space: space, dids: dids))
    }
}
