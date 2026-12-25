import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsMultiPostRepostViaRepostItem: Hashable, Sendable, JSON.Coded {
        public var post: String
        @Named("viaRepost")
        public var viaRepost: String

        public init(post: String, viaRepost: String) {
            self.post = post
            self.viaRepost = viaRepost
        }
    }
}
