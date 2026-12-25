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

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationDefsChatPreference: Hashable, Sendable, JSON.Coded {
        public var include: Bluesky.AppBskyNotificationDefsChatPreference.Include
        public var push: Bool

        public init(include: Bluesky.AppBskyNotificationDefsChatPreference.Include, push: Bool) {
            self.include = include
            self.push = push
        }
    }
}

extension Bluesky.AppBskyNotificationDefsChatPreference {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case all
        case accepted
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "all": .all
                case "accepted": .accepted
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .all: "all"
            case .accepted: "accepted"
            case .other(let value): value
            }
        }
    }
}
