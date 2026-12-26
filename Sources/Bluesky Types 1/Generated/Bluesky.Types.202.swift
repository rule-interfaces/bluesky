public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsSubscribedPostGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyNotificationGetGroupedNotificationsSubscribedPostGroup.TypeValue
        public var items: [Bluesky.AppBskyNotificationGetGroupedNotificationsSubscribedPostItem]

        public init(items: [Bluesky.AppBskyNotificationGetGroupedNotificationsSubscribedPostItem]) {
            self.items = items
            self.type = .appBskyNotificationGetGroupedNotificationsSubscribedPostGroup
        }

        private init(type: Bluesky.AppBskyNotificationGetGroupedNotificationsSubscribedPostGroup.TypeValue, items: [Bluesky.AppBskyNotificationGetGroupedNotificationsSubscribedPostItem]) {
            self.type = type
            self.items = items
        }
    }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsSubscribedPostGroup.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsSubscribedPostGroup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyNotificationGetGroupedNotificationsSubscribedPostGroup = "app.bsky.notification.getGroupedNotifications#subscribedPostGroup"
    }
}
