public import Bluesky
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsVerifiedNotification: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyNotificationGetGroupedNotificationsVerifiedNotification.TypeValue
        public var actor: Coder::Coder.Text<W3C.DID>

        public init(actor: Coder::Coder.Text<W3C.DID>) {
            self.actor = actor
            self.type = .appBskyNotificationGetGroupedNotificationsVerifiedNotification
        }

        private init(type: Bluesky.AppBskyNotificationGetGroupedNotificationsVerifiedNotification.TypeValue, actor: Coder::Coder.Text<W3C.DID>) {
            self.type = type
            self.actor = actor
        }
    }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsVerifiedNotification.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsVerifiedNotification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyNotificationGetGroupedNotificationsVerifiedNotification = "app.bsky.notification.getGroupedNotifications#verifiedNotification"
    }
}
