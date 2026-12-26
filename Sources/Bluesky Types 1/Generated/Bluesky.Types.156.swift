public import Bluesky
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneSafelinkSyncSourceSourceRule: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var pattern: Bluesky.ToolsOzoneSafelinkSyncSourceSourceRule.Pattern
        public var action: Bluesky.ToolsOzoneSafelinkSyncSourceSourceRule.Action
        public var reason: Bluesky.ToolsOzoneSafelinkSyncSourceSourceRule.Reason

        public init(
            url: String,
            pattern: Bluesky.ToolsOzoneSafelinkSyncSourceSourceRule.Pattern,
            action: Bluesky.ToolsOzoneSafelinkSyncSourceSourceRule.Action,
            reason: Bluesky.ToolsOzoneSafelinkSyncSourceSourceRule.Reason
        ) {
            self.url = url
            self.pattern = pattern
            self.action = action
            self.reason = reason
        }
    }
}

extension Bluesky.ToolsOzoneSafelinkSyncSourceSourceRule.Pattern {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "domain": .domain
            case "url": .url
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .domain: "domain"
        case .url: "url"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneSafelinkSyncSourceSourceRule.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "warn": .warn
            case "whitelist": .whitelist
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .warn: "warn"
        case .whitelist: "whitelist"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneSafelinkSyncSourceSourceRule.Reason {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .csam: "csam"
        case .spam: "spam"
        case .phishing: "phishing"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneSafelinkSyncSourceSourceRule {
    public enum Pattern: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case domain
        case url
        case other(String)
    }
}

extension Bluesky.ToolsOzoneSafelinkSyncSourceSourceRule {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case warn
        case whitelist
        case other(String)
    }
}

extension Bluesky.ToolsOzoneSafelinkSyncSourceSourceRule {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case csam
        case spam
        case phishing
        case none
        case other(String)
    }
}
