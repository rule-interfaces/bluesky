public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsMentionNotification: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyNotificationGetGroupedNotificationsMentionNotification.TypeValue
        public var post: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var parent: Coder::Coder.Text<Bluesky.ATProtocol.URI>?

        public init(post: Coder::Coder.Text<Bluesky.ATProtocol.URI>, parent: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil) {
            self.post = post
            self.parent = parent
            self.type = .appBskyNotificationGetGroupedNotificationsMentionNotification
        }

        private init(
            type: Bluesky.AppBskyNotificationGetGroupedNotificationsMentionNotification.TypeValue,
            post: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            parent: Coder::Coder.Text<Bluesky.ATProtocol.URI>?
        ) {
            self.type = type
            self.post = post
            self.parent = parent
        }
    }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsMentionNotification.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsMentionNotification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyNotificationGetGroupedNotificationsMentionNotification = "app.bsky.notification.getGroupedNotifications#mentionNotification"
    }
}
