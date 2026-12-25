public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsMultiPostRepostItem: Hashable, Sendable, JSON.Coded {
        public var post: String

        public init(post: String) {
            self.post = post
        }
    }
}
