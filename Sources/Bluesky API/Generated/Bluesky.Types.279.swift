import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsSubscribedPostGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var items: [Bluesky.AppBskyNotificationGetGroupedNotificationsSubscribedPostItem]

        public init(type: String, items: [Bluesky.AppBskyNotificationGetGroupedNotificationsSubscribedPostItem]) {
            self.type = type
            self.items = items
        }
    }
}
