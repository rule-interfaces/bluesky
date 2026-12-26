public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsRepostViaRepostGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyNotificationGetGroupedNotificationsRepostViaRepostGroup.TypeValue
        public var post: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        @Named("viaRepost")
        public var viaRepost: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var items: [Bluesky.AppBskyNotificationGetGroupedNotificationsRepostViaRepostItem]

        public init(
            post: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            viaRepost: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            items: [Bluesky.AppBskyNotificationGetGroupedNotificationsRepostViaRepostItem]
        ) {
            self.post = post
            self.viaRepost = viaRepost
            self.items = items
            self.type = .appBskyNotificationGetGroupedNotificationsRepostViaRepostGroup
        }

        private init(
            type: Bluesky.AppBskyNotificationGetGroupedNotificationsRepostViaRepostGroup.TypeValue,
            post: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            viaRepost: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            items: [Bluesky.AppBskyNotificationGetGroupedNotificationsRepostViaRepostItem]
        ) {
            self.type = type
            self.post = post
            self.viaRepost = viaRepost
            self.items = items
        }
    }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsRepostViaRepostGroup.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsRepostViaRepostGroup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyNotificationGetGroupedNotificationsRepostViaRepostGroup = "app.bsky.notification.getGroupedNotifications#repostViaRepostGroup"
    }
}
