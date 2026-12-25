import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneSafelinkDefsUrlRule: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var pattern: Bluesky.ToolsOzoneSafelinkDefsUrlRule.Pattern
        public var action: Bluesky.ToolsOzoneSafelinkDefsUrlRule.Action
        public var reason: Bluesky.ToolsOzoneSafelinkDefsUrlRule.Reason
        @Named("createdBy")
        public var createdBy: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var source: String?
        public var comment: String?

        public init(
            url: String,
            pattern: Bluesky.ToolsOzoneSafelinkDefsUrlRule.Pattern,
            action: Bluesky.ToolsOzoneSafelinkDefsUrlRule.Action,
            reason: Bluesky.ToolsOzoneSafelinkDefsUrlRule.Reason,
            createdBy: String,
            createdAt: String,
            updatedAt: String,
            source: String? = nil,
            comment: String? = nil
        ) {
            self.url = url
            self.pattern = pattern
            self.action = action
            self.reason = reason
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.source = source
            self.comment = comment
        }
    }
}

extension Bluesky.ToolsOzoneSafelinkDefsUrlRule {
    public enum Pattern: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case domain
        case url
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "domain": .domain
                case "url": .url
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .domain: "domain"
            case .url: "url"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.ToolsOzoneSafelinkDefsUrlRule {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case block
        case warn
        case whitelist
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "block": .block
                case "warn": .warn
                case "whitelist": .whitelist
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .block: "block"
            case .warn: "warn"
            case .whitelist: "whitelist"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.ToolsOzoneSafelinkDefsUrlRule {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case csam
        case spam
        case phishing
        case none
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "csam": .csam
                case "spam": .spam
                case "phishing": .phishing
                case "none": .none
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .csam: "csam"
            case .spam: "spam"
            case .phishing: "phishing"
            case .none: "none"
            case .other(let value): value
            }
        }
    }
}
