public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsRepostGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyNotificationGetGroupedNotificationsRepostGroup.TypeValue
        public var post: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var items: [Bluesky.AppBskyNotificationGetGroupedNotificationsRepostItem]

        public init(post: Coder::Coder.Text<Bluesky.ATProtocol.URI>, items: [Bluesky.AppBskyNotificationGetGroupedNotificationsRepostItem]) {
            self.post = post
            self.items = items
            self.type = .appBskyNotificationGetGroupedNotificationsRepostGroup
        }

        private init(
            type: Bluesky.AppBskyNotificationGetGroupedNotificationsRepostGroup.TypeValue,
            post: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            items: [Bluesky.AppBskyNotificationGetGroupedNotificationsRepostItem]
        ) {
            self.type = type
            self.post = post
            self.items = items
        }
    }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsRepostGroup.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsRepostGroup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyNotificationGetGroupedNotificationsRepostGroup = "app.bsky.notification.getGroupedNotifications#repostGroup"
    }
}
