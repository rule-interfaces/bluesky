import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsLikeGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var post: String
        public var items: [Bluesky.AppBskyNotificationGetGroupedNotificationsLikeItem]

        public init(type: String, post: String, items: [Bluesky.AppBskyNotificationGetGroupedNotificationsLikeItem]) {
            self.type = type
            self.post = post
            self.items = items
        }
    }
}
