public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsLikeViaRepostGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyNotificationGetGroupedNotificationsLikeViaRepostGroup.TypeValue
        public var post: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        @Named("viaRepost")
        public var viaRepost: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var items: [Bluesky.AppBskyNotificationGetGroupedNotificationsLikeViaRepostItem]

        public init(
            post: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            viaRepost: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            items: [Bluesky.AppBskyNotificationGetGroupedNotificationsLikeViaRepostItem]
        ) {
            self.post = post
            self.viaRepost = viaRepost
            self.items = items
            self.type = .appBskyNotificationGetGroupedNotificationsLikeViaRepostGroup
        }

        private init(
            type: Bluesky.AppBskyNotificationGetGroupedNotificationsLikeViaRepostGroup.TypeValue,
            post: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            viaRepost: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            items: [Bluesky.AppBskyNotificationGetGroupedNotificationsLikeViaRepostItem]
        ) {
            self.type = type
            self.post = post
            self.viaRepost = viaRepost
            self.items = items
        }
    }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsLikeViaRepostGroup.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsLikeViaRepostGroup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyNotificationGetGroupedNotificationsLikeViaRepostGroup = "app.bsky.notification.getGroupedNotifications#likeViaRepostGroup"
    }
}
