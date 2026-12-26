public import Bluesky

extension Bluesky.Path.Tools {
    public struct Ozone: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Tools {
    public var ozone: Bluesky.Path.Tools.Ozone { .init(contract: contract) }
}
