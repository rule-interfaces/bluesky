public import Bluesky
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsMultiPostLikeGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostLikeGroup.TypeValue
        public var actor: Coder::Coder.Text<W3C.DID>
        public var items: [Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostLikeItem]

        public init(actor: Coder::Coder.Text<W3C.DID>, items: [Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostLikeItem]) {
            self.actor = actor
            self.items = items
            self.type = .appBskyNotificationGetGroupedNotificationsMultiPostLikeGroup
        }

        private init(
            type: Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostLikeGroup.TypeValue,
            actor: Coder::Coder.Text<W3C.DID>,
            items: [Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostLikeItem]
        ) {
            self.type = type
            self.actor = actor
            self.items = items
        }
    }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostLikeGroup.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostLikeGroup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyNotificationGetGroupedNotificationsMultiPostLikeGroup = "app.bsky.notification.getGroupedNotifications#multiPostLikeGroup"
    }
}
