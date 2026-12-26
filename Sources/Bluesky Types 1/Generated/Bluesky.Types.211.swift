public import Bluesky
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsContactMatchNotification: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyNotificationGetGroupedNotificationsContactMatchNotification.TypeValue
        public var actor: Coder::Coder.Text<W3C.DID>

        public init(actor: Coder::Coder.Text<W3C.DID>) {
            self.actor = actor
            self.type = .appBskyNotificationGetGroupedNotificationsContactMatchNotification
        }

        private init(type: Bluesky.AppBskyNotificationGetGroupedNotificationsContactMatchNotification.TypeValue, actor: Coder::Coder.Text<W3C.DID>) {
            self.type = type
            self.actor = actor
        }
    }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsContactMatchNotification.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsContactMatchNotification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyNotificationGetGroupedNotificationsContactMatchNotification = "app.bsky.notification.getGroupedNotifications#contactMatchNotification"
    }
}
