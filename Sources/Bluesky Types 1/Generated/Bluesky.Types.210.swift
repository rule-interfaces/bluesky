public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsStarterPackJoinedNotification: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyNotificationGetGroupedNotificationsStarterPackJoinedNotification.TypeValue
        public var actor: Coder::Coder.Text<W3C.DID>
        @Named("starterPack")
        public var starterPack: Coder::Coder.Text<Bluesky.ATProtocol.URI>

        public init(actor: Coder::Coder.Text<W3C.DID>, starterPack: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.actor = actor
            self.starterPack = starterPack
            self.type = .appBskyNotificationGetGroupedNotificationsStarterPackJoinedNotification
        }

        private init(
            type: Bluesky.AppBskyNotificationGetGroupedNotificationsStarterPackJoinedNotification.TypeValue,
            actor: Coder::Coder.Text<W3C.DID>,
            starterPack: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        ) {
            self.type = type
            self.actor = actor
            self.starterPack = starterPack
        }
    }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsStarterPackJoinedNotification.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsStarterPackJoinedNotification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyNotificationGetGroupedNotificationsStarterPackJoinedNotification = "app.bsky.notification.getGroupedNotifications#starterPackJoinedNotification"
    }
}
