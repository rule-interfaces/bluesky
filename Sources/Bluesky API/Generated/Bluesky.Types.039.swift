import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyGraphDefsListItemView: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var subject: Bluesky.AppBskyActorDefsProfileView
        @Named("subjectOptedOut")
        public var subjectOptedOut: Bool?

        public init(uri: String, subject: Bluesky.AppBskyActorDefsProfileView, subjectOptedOut: Bool? = nil) {
            self.uri = uri
            self.subject = subject
            self.subjectOptedOut = subjectOptedOut
        }
    }
}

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
