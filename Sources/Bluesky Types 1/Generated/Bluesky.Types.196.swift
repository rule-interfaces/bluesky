public import Bluesky
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsMultiPostLikeViaRepostGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostLikeViaRepostGroup.TypeValue
        public var actor: Coder::Coder.Text<W3C.DID>
        public var items: [Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostLikeViaRepostItem]

        public init(actor: Coder::Coder.Text<W3C.DID>, items: [Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostLikeViaRepostItem]) {
            self.actor = actor
            self.items = items
            self.type = .appBskyNotificationGetGroupedNotificationsMultiPostLikeViaRepostGroup
        }

        private init(
            type: Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostLikeViaRepostGroup.TypeValue,
            actor: Coder::Coder.Text<W3C.DID>,
            items: [Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostLikeViaRepostItem]
        ) {
            self.type = type
            self.actor = actor
            self.items = items
        }
    }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostLikeViaRepostGroup.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostLikeViaRepostGroup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyNotificationGetGroupedNotificationsMultiPostLikeViaRepostGroup = "app.bsky.notification.getGroupedNotifications#multiPostLikeViaRepostGroup"
    }
}
