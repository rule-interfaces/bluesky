public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsProfileAssociatedActivitySubscription: Hashable, Sendable, JSON.Coded {
        @Named("allowSubscriptions")
        public var allowSubscriptions: Bluesky.AppBskyActorDefsProfileAssociatedActivitySubscription.AllowSubscriptions

        public init(allowSubscriptions: Bluesky.AppBskyActorDefsProfileAssociatedActivitySubscription.AllowSubscriptions) {
            self.allowSubscriptions = allowSubscriptions
        }
    }
}

extension Bluesky.AppBskyActorDefsProfileAssociatedActivitySubscription.AllowSubscriptions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "followers": .followers
            case "mutuals": .mutuals
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .followers: "followers"
        case .mutuals: "mutuals"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Bluesky.AppBskyActorDefsProfileAssociatedActivitySubscription {
    public enum AllowSubscriptions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case followers
        case mutuals
        case none
        case other(String)
    }
}
