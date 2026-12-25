import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsMultiPostLikeViaRepostGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var actor: String
        public var items: [Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostLikeViaRepostItem]

        public init(type: String, actor: String, items: [Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostLikeViaRepostItem]) {
            self.type = type
            self.actor = actor
            self.items = items
        }
    }
}
