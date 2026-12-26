public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyGraphGetListsWithMembershipListWithMembership: Hashable, Sendable, JSON.Coded {
        public var list: Bluesky.AppBskyGraphDefsListView
        @Named("listItem")
        public var listItem: Bluesky.AppBskyGraphDefsListItemView?

        public init(list: Bluesky.AppBskyGraphDefsListView, listItem: Bluesky.AppBskyGraphDefsListItemView? = nil) {
            self.list = list
            self.listItem = listItem
        }
    }
}
