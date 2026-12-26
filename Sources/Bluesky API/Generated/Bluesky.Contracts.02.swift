public import Bluesky

extension Bluesky {
    public struct Path: Sendable {
        package let contract: BlueskyContracts.API

        public init(_ api: BlueskyContracts.API) { contract = api }
    }
}
