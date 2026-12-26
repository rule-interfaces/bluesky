public import Bluesky

extension Bluesky.Path {
    public struct Tools: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path {
    public var tools: Bluesky.Path.Tools { .init(contract: contract) }
}
