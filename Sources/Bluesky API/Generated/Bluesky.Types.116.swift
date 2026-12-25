public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyNotificationDefsChatPreference: Hashable, Sendable, JSON.Coded {
        public var include: Bluesky.ChatBskyNotificationDefsChatPreference.Include
        public var push: Bool

        public init(include: Bluesky.ChatBskyNotificationDefsChatPreference.Include, push: Bool) {
            self.include = include
            self.push = push
        }
    }
}

extension Bluesky.ChatBskyNotificationDefsChatPreference {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case all
        case follows
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "all": .all
                case "follows": .follows
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .all: "all"
            case .follows: "follows"
            case .other(let value): value
            }
        }
    }
}
