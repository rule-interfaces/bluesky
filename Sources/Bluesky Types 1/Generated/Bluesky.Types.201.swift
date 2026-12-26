public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsFollowGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyNotificationGetGroupedNotificationsFollowGroup.TypeValue
        public var items: [Bluesky.AppBskyNotificationGetGroupedNotificationsFollowItem]

        public init(items: [Bluesky.AppBskyNotificationGetGroupedNotificationsFollowItem]) {
            self.items = items
            self.type = .appBskyNotificationGetGroupedNotificationsFollowGroup
        }

        private init(type: Bluesky.AppBskyNotificationGetGroupedNotificationsFollowGroup.TypeValue, items: [Bluesky.AppBskyNotificationGetGroupedNotificationsFollowItem]) {
            self.type = type
            self.items = items
        }
    }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsFollowGroup.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsFollowGroup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyNotificationGetGroupedNotificationsFollowGroup = "app.bsky.notification.getGroupedNotifications#followGroup"
    }
}
