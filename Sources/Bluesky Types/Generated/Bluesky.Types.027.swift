public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyGraphGetStarterPacksWithMembershipStarterPackWithMembership: Hashable, Sendable, JSON.Coded {
        @Named("starterPack")
        public var starterPack: Bluesky.AppBskyGraphDefsStarterPackView
        @Named("listItem")
        public var listItem: Bluesky.AppBskyGraphDefsListItemView?

        public init(starterPack: Bluesky.AppBskyGraphDefsStarterPackView, listItem: Bluesky.AppBskyGraphDefsListItemView? = nil) {
            self.starterPack = starterPack
            self.listItem = listItem
        }
    }
}
