import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredUnderAge: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var age: Int64
        public var access: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredUnderAge.Access

        public init(type: String, age: Int64, access: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredUnderAge.Access) {
            self.type = type
            self.age = age
            self.access = access
        }
    }
}

extension Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredUnderAge {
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
