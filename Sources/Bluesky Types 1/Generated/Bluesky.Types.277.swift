public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyAgeassuranceDefsConfigRegionRuleDefault: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleDefault.TypeValue
        public var access: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleDefault.Access

        public init(access: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleDefault.Access) {
            self.access = access
            self.type = .appBskyAgeassuranceDefsConfigRegionRuleDefault
        }

        private init(type: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleDefault.TypeValue, access: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleDefault.Access) {
            self.type = type
            self.access = access
        }
    }
}

extension Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleDefault.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleDefault.Access {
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

extension Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleDefault {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyAgeassuranceDefsConfigRegionRuleDefault = "app.bsky.ageassurance.defs#configRegionRuleDefault"
    }
}

extension Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleDefault {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case none
        case safe
        case full
        case other(String)
    }
}
