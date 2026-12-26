public import Bluesky
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsKnownFollowers: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var followers: [Bluesky.AppBskyActorDefsProfileViewBasic]

        public init(count: Int64, followers: [Bluesky.AppBskyActorDefsProfileViewBasic]) {
            self.count = count
            self.followers = followers
        }
    }
}
