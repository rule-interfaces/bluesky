public import Bluesky
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsMultiPostRepostViaRepostGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostRepostViaRepostGroup.TypeValue
        public var actor: Coder::Coder.Text<W3C.DID>
        public var items: [Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostRepostViaRepostItem]

        public init(actor: Coder::Coder.Text<W3C.DID>, items: [Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostRepostViaRepostItem]) {
            self.actor = actor
            self.items = items
            self.type = .appBskyNotificationGetGroupedNotificationsMultiPostRepostViaRepostGroup
        }

        private init(
            type: Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostRepostViaRepostGroup.TypeValue,
            actor: Coder::Coder.Text<W3C.DID>,
            items: [Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostRepostViaRepostItem]
        ) {
            self.type = type
            self.actor = actor
            self.items = items
        }
    }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostRepostViaRepostGroup.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostRepostViaRepostGroup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyNotificationGetGroupedNotificationsMultiPostRepostViaRepostGroup = "app.bsky.notification.getGroupedNotifications#multiPostRepostViaRepostGroup"
    }
}
