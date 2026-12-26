public import Bluesky

extension Bluesky.Path {
    public struct App: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path {
    public var app: Bluesky.Path.App { .init(contract: contract) }
}
