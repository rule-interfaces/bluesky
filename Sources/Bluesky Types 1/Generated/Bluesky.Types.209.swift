public import Bluesky
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsUnverifiedNotification: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyNotificationGetGroupedNotificationsUnverifiedNotification.TypeValue
        public var actor: Coder::Coder.Text<W3C.DID>

        public init(actor: Coder::Coder.Text<W3C.DID>) {
            self.actor = actor
            self.type = .appBskyNotificationGetGroupedNotificationsUnverifiedNotification
        }

        private init(type: Bluesky.AppBskyNotificationGetGroupedNotificationsUnverifiedNotification.TypeValue, actor: Coder::Coder.Text<W3C.DID>) {
            self.type = type
            self.actor = actor
        }
    }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsUnverifiedNotification.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsUnverifiedNotification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyNotificationGetGroupedNotificationsUnverifiedNotification = "app.bsky.notification.getGroupedNotifications#unverifiedNotification"
    }
}
