public import Bluesky
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationDefsActivitySubscription: Hashable, Sendable, JSON.Coded {
        public var post: Bool
        public var reply: Bool

        public init(post: Bool, reply: Bool) {
            self.post = post
            self.reply = reply
        }
    }
}
