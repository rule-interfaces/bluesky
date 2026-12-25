import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyAgeassuranceDefsConfigRegionRuleIfAccountNewerThan: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var date: String
        public var access: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAccountNewerThan.Access

        public init(type: String, date: String, access: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAccountNewerThan.Access) {
            self.type = type
            self.date = date
            self.access = access
        }
    }
}

extension Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAccountNewerThan {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case unknown
        case none
        case safe
        case full
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "unknown": .unknown
                case "none": .none
                case "safe": .safe
                case "full": .full
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .unknown: "unknown"
            case .none: "none"
            case .safe: "safe"
            case .full: "full"
            case .other(let value): value
            }
        }
    }
}
