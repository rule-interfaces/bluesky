public import Bluesky

extension Bluesky.Path {
    public struct Chat: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path {
    public var chat: Bluesky.Path.Chat { .init(contract: contract) }
}
