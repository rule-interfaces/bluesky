import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsRepostViaRepostGroup: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var post: String
        @Named("viaRepost")
        public var viaRepost: String
        public var items: [Bluesky.AppBskyNotificationGetGroupedNotificationsRepostViaRepostItem]

        public init(type: String, post: String, viaRepost: String, items: [Bluesky.AppBskyNotificationGetGroupedNotificationsRepostViaRepostItem]) {
            self.type = type
            self.post = post
            self.viaRepost = viaRepost
            self.items = items
        }
    }
}
