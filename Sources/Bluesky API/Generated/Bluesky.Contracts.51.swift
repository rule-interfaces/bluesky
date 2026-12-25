extension Bluesky {
    public struct Path: Sendable {
        let contract: Bluesky.API
        public var app: Bluesky.Path.App { .init(contract: contract) }
        public var chat: Bluesky.Path.Chat { .init(contract: contract) }
        public var com: Bluesky.Path.Com { .init(contract: contract) }
        public var tools: Bluesky.Path.Tools { .init(contract: contract) }

        public init(_ api: Bluesky.API) { contract = api }
    }
}
