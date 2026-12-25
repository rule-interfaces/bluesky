public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsSubscribedPostItem: Hashable, Sendable, JSON.Coded {
        public var actor: String
        public var post: String
        public var parent: String?

        public init(actor: String, post: String, parent: String? = nil) {
            self.actor = actor
            self.post = post
            self.parent = parent
        }
    }
}
