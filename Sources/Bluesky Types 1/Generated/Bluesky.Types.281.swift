public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyAgeassuranceDefsConfigRegionRuleIfAssuredUnderAge: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAssuredUnderAge.TypeValue
        public var age: Int64
        public var access: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAssuredUnderAge.Access

        public init(age: Int64, access: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAssuredUnderAge.Access) {
            self.age = age
            self.access = access
            self.type = .appBskyAgeassuranceDefsConfigRegionRuleIfAssuredUnderAge
        }

        private init(type: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAssuredUnderAge.TypeValue, age: Int64, access: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAssuredUnderAge.Access) {
            self.type = type
            self.age = age
            self.access = access
        }
    }
}

extension Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAssuredUnderAge.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAssuredUnderAge.Access {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .none: "none"
        case .safe: "safe"
        case .full: "full"
        case .other(let value): value
        }
    }
}

extension Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAssuredUnderAge {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyAgeassuranceDefsConfigRegionRuleIfAssuredUnderAge = "app.bsky.ageassurance.defs#configRegionRuleIfAssuredUnderAge"
    }
}

extension Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAssuredUnderAge {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case none
        case safe
        case full
        case other(String)
    }
}
