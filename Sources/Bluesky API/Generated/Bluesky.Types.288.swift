import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsContactMatchNotification: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var actor: String

        public init(type: String, actor: String) {
            self.type = type
            self.actor = actor
        }
    }
}
