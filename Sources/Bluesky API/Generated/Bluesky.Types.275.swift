import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsRepostGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var post: String
        public var items: [Bluesky.AppBskyNotificationGetGroupedNotificationsRepostItem]

        public init(type: String, post: String, items: [Bluesky.AppBskyNotificationGetGroupedNotificationsRepostItem]) {
            self.type = type
            self.post = post
            self.items = items
        }
    }
}
