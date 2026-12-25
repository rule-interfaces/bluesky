import Coder_Macros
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

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedDefsAgeAssuranceState: Hashable, Sendable, JSON.Coded {
        public var status: Bluesky.AppBskyUnspeccedDefsAgeAssuranceState.Status
        @Named("lastInitiatedAt")
        public var lastInitiatedAt: String?

        public init(status: Bluesky.AppBskyUnspeccedDefsAgeAssuranceState.Status, lastInitiatedAt: String? = nil) {
            self.status = status
            self.lastInitiatedAt = lastInitiatedAt
        }
    }
}

extension Bluesky.AppBskyUnspeccedDefsAgeAssuranceState {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case unknown
        case pending
        case assured
        case blocked
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "unknown": .unknown
                case "pending": .pending
                case "assured": .assured
                case "blocked": .blocked
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .unknown: "unknown"
            case .pending: "pending"
            case .assured: "assured"
            case .blocked: "blocked"
            case .other(let value): value
            }
        }
    }
}
