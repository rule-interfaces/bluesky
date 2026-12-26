public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsGeneratorLikeGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyNotificationGetGroupedNotificationsGeneratorLikeGroup.TypeValue
        public var generator: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var items: [Bluesky.AppBskyNotificationGetGroupedNotificationsGeneratorLikeItem]

        public init(generator: Coder::Coder.Text<Bluesky.ATProtocol.URI>, items: [Bluesky.AppBskyNotificationGetGroupedNotificationsGeneratorLikeItem]) {
            self.generator = generator
            self.items = items
            self.type = .appBskyNotificationGetGroupedNotificationsGeneratorLikeGroup
        }

        private init(
            type: Bluesky.AppBskyNotificationGetGroupedNotificationsGeneratorLikeGroup.TypeValue,
            generator: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            items: [Bluesky.AppBskyNotificationGetGroupedNotificationsGeneratorLikeItem]
        ) {
            self.type = type
            self.generator = generator
            self.items = items
        }
    }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsGeneratorLikeGroup.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsGeneratorLikeGroup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyNotificationGetGroupedNotificationsGeneratorLikeGroup = "app.bsky.notification.getGroupedNotifications#generatorLikeGroup"
    }
}
