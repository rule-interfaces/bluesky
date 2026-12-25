import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsStarterPackJoinedNotification: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var actor: String
        @Named("starterPack")
        public var starterPack: String

        public init(type: String, actor: String, starterPack: String) {
            self.type = type
            self.actor = actor
            self.starterPack = starterPack
        }
    }
}
