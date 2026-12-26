public import Bluesky

extension Bluesky.Path.App {
    public struct Bsky: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.App {
    public var bsky: Bluesky.Path.App.Bsky { .init(contract: contract) }
}
