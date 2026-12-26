public import Bluesky

extension Bluesky.Path.Com {
    public struct Atproto: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Com {
    public var atproto: Bluesky.Path.Com.Atproto { .init(contract: contract) }
}
