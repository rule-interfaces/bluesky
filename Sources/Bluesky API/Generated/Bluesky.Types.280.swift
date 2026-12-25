import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsGeneratorLikeGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var generator: String
        public var items: [Bluesky.AppBskyNotificationGetGroupedNotificationsGeneratorLikeItem]

        public init(type: String, generator: String, items: [Bluesky.AppBskyNotificationGetGroupedNotificationsGeneratorLikeItem]) {
            self.type = type
            self.generator = generator
            self.items = items
        }
    }
}
