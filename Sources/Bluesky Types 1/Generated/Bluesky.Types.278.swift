public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredOverAge: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredOverAge.TypeValue
        public var age: Int64
        public var access: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredOverAge.Access

        public init(age: Int64, access: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredOverAge.Access) {
            self.age = age
            self.access = access
            self.type = .appBskyAgeassuranceDefsConfigRegionRuleIfDeclaredOverAge
        }

        private init(type: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredOverAge.TypeValue, age: Int64, access: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredOverAge.Access) {
            self.type = type
            self.age = age
            self.access = access
        }
    }
}

extension Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredOverAge.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredOverAge.Access {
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

extension Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredOverAge {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyAgeassuranceDefsConfigRegionRuleIfDeclaredOverAge = "app.bsky.ageassurance.defs#configRegionRuleIfDeclaredOverAge"
    }
}

extension Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfDeclaredOverAge {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case none
        case safe
        case full
        case other(String)
    }
}
