import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyAgeassuranceDefsConfig: Hashable, Sendable, JSON.Coded {
        public var regions: [Bluesky.AppBskyAgeassuranceDefsConfigRegion]

        public init(regions: [Bluesky.AppBskyAgeassuranceDefsConfigRegion]) {
            self.regions = regions
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyAgeassuranceDefsStateMetadata: Hashable, Sendable, JSON.Coded {
        @Named("accountCreatedAt")
        public var accountCreatedAt: String?

        public init(accountCreatedAt: String? = nil) {
            self.accountCreatedAt = accountCreatedAt
        }
    }
}
