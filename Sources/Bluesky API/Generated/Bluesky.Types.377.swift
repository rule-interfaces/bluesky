import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyAgeassuranceDefsConfigRegionRuleDefault: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var access: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleDefault.Access

        public init(type: String, access: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleDefault.Access) {
            self.type = type
            self.access = access
        }
    }
}

extension Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleDefault {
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
