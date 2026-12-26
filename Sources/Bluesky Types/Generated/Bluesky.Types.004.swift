public import Bluesky
public import Bluesky_Types_1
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
