public import Bluesky
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsMultiPostRepostGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostRepostGroup.TypeValue
        public var actor: Coder::Coder.Text<W3C.DID>
        public var items: [Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostRepostItem]

        public init(actor: Coder::Coder.Text<W3C.DID>, items: [Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostRepostItem]) {
            self.actor = actor
            self.items = items
            self.type = .appBskyNotificationGetGroupedNotificationsMultiPostRepostGroup
        }

        private init(
            type: Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostRepostGroup.TypeValue,
            actor: Coder::Coder.Text<W3C.DID>,
            items: [Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostRepostItem]
        ) {
            self.type = type
            self.actor = actor
            self.items = items
        }
    }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostRepostGroup.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostRepostGroup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyNotificationGetGroupedNotificationsMultiPostRepostGroup = "app.bsky.notification.getGroupedNotifications#multiPostRepostGroup"
    }
}
