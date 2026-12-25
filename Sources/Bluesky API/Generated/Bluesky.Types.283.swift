import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsMentionNotification: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var post: String
        public var parent: String?

        public init(type: String, post: String, parent: String? = nil) {
            self.type = type
            self.post = post
            self.parent = parent
        }
    }
}
