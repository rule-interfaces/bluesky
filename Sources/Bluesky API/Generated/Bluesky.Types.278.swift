import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsFollowGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var items: [Bluesky.AppBskyNotificationGetGroupedNotificationsFollowItem]

        public init(type: String, items: [Bluesky.AppBskyNotificationGetGroupedNotificationsFollowItem]) {
            self.type = type
            self.items = items
        }
    }
}
