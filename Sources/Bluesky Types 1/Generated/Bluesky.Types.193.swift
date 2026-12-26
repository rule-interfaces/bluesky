public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsLikeGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyNotificationGetGroupedNotificationsLikeGroup.TypeValue
        public var post: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var items: [Bluesky.AppBskyNotificationGetGroupedNotificationsLikeItem]

        public init(post: Coder::Coder.Text<Bluesky.ATProtocol.URI>, items: [Bluesky.AppBskyNotificationGetGroupedNotificationsLikeItem]) {
            self.post = post
            self.items = items
            self.type = .appBskyNotificationGetGroupedNotificationsLikeGroup
        }

        private init(
            type: Bluesky.AppBskyNotificationGetGroupedNotificationsLikeGroup.TypeValue,
            post: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            items: [Bluesky.AppBskyNotificationGetGroupedNotificationsLikeItem]
        ) {
            self.type = type
            self.post = post
            self.items = items
        }
    }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsLikeGroup.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsLikeGroup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyNotificationGetGroupedNotificationsLikeGroup = "app.bsky.notification.getGroupedNotifications#likeGroup"
    }
}
