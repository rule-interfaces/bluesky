public import Bluesky

extension Bluesky.Path {
    public struct Com: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path {
    public var com: Bluesky.Path.Com { .init(contract: contract) }
}
