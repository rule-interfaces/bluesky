public import Bluesky

extension Bluesky.Path.Chat {
    public struct Bsky: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Chat {
    public var bsky: Bluesky.Path.Chat.Bsky { .init(contract: contract) }
}
