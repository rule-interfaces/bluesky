import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsFollowItem: Hashable, Sendable, JSON.Coded {
        public var actor: String
        @Named("starterPack")
        public var starterPack: String?

        public init(actor: String, starterPack: String? = nil) {
            self.actor = actor
            self.starterPack = starterPack
        }
    }
}
