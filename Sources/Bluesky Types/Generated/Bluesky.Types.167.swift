public import Bluesky
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsKnownLikers: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var actors: [Bluesky.AppBskyActorDefsProfileViewBasic]

        public init(count: Int64, actors: [Bluesky.AppBskyActorDefsProfileViewBasic]) {
            self.count = count
            self.actors = actors
        }
    }
}
