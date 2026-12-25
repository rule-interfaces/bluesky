public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetConfigLiveNowConfig: Hashable, Sendable, JSON.Coded {
        public var did: String
        public var domains: [String]

        public init(did: String, domains: [String]) {
            self.did = did
            self.domains = domains
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetPostThreadOtherV2ThreadItem: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var depth: Int64
        public var value: Bluesky.AppBskyUnspeccedDefsThreadItemPost

        public init(uri: String, depth: Int64, value: Bluesky.AppBskyUnspeccedDefsThreadItemPost) {
            self.uri = uri
            self.depth = depth
            self.value = value
        }
    }
}
