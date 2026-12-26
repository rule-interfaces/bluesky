public import Bluesky
public import JSON
public import JSON_Macros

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

extension Bluesky.AppBskyNotificationDefsChatPreference.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "accepted": .accepted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .accepted: "accepted"
        case .other(let value): value
        }
    }
}

extension Bluesky.AppBskyNotificationDefsChatPreference {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case accepted
        case other(String)
    }
}
