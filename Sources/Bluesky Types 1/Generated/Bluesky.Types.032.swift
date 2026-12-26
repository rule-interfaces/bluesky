public import Bluesky
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationDefsPreference: Hashable, Sendable, JSON.Coded {
        public var list: Bool
        public var push: Bool

        public init(list: Bool, push: Bool) {
            self.list = list
            self.push = push
        }
    }
}
