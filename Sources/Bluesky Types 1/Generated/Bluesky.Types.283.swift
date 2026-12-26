public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyAgeassuranceDefsConfigRegionRuleIfAccountOlderThan: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAccountOlderThan.TypeValue
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var access: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAccountOlderThan.Access

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, access: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAccountOlderThan.Access) {
            self.date = date
            self.access = access
            self.type = .appBskyAgeassuranceDefsConfigRegionRuleIfAccountOlderThan
        }

        private init(
            type: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAccountOlderThan.TypeValue,
            date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            access: Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAccountOlderThan.Access
        ) {
            self.type = type
            self.date = date
            self.access = access
        }
    }
}

extension Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAccountOlderThan.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAccountOlderThan.Access {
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

extension Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAccountOlderThan {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyAgeassuranceDefsConfigRegionRuleIfAccountOlderThan = "app.bsky.ageassurance.defs#configRegionRuleIfAccountOlderThan"
    }
}

extension Bluesky.AppBskyAgeassuranceDefsConfigRegionRuleIfAccountOlderThan {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case none
        case safe
        case full
        case other(String)
    }
}
