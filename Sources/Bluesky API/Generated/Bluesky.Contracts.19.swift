public import Bluesky
public import Bluesky_API_Contracts_2
public import Bluesky_Types
public import JSON

extension Bluesky.Path.Chat.Bsky {
    public struct Actor: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Chat.Bsky {
    public var actor: Bluesky.Path.Chat.Bsky.Actor { .init(contract: contract) }
}

extension Bluesky.Path.Chat.Bsky.Actor {
    public func deleteAccount() async throws(Bluesky.Failure) -> JSON { try await self.contract.chat.bsky.actor.deleteAccount() }

    public func exportAccountData() async throws(Bluesky.Failure) -> String { try await self.contract.chat.bsky.actor.exportAccountData() }

    public func getStatus() async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Actor.Reply.GetStatus { try await self.contract.chat.bsky.actor.getStatus() }
}
