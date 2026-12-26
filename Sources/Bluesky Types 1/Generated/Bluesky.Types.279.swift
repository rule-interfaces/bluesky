public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredUnderAge: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredUnderAge.TypeValue
        public var age: Int64
        public var access: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredUnderAge.Access

        public init(age: Int64, access: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredUnderAge.Access) {
            self.age = age
            self.access = access
            self.type = .appBskyAgeassuranceDefsConfigRegionRuleIfDeclaredUnderAge
        }

        private init(type: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredUnderAge.TypeValue, age: Int64, access: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredUnderAge.Access) {
            self.type = type
            self.age = age
            self.access = access
        }
    }
}

extension Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredUnderAge.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredUnderAge.Access {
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

extension Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredUnderAge {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyAgeassuranceDefsConfigRegionRuleIfDeclaredUnderAge = "app.bsky.ageassurance.defs#configRegionRuleIfDeclaredUnderAge"
    }
}

extension Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredUnderAge {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case none
        case safe
        case full
        case other(String)
    }
}
