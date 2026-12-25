import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneSafelinkDefsEvent: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        @Named("eventType")
        public var eventType: Bluesky.ToolsOzoneSafelinkDefsEvent.EventType
        public var url: String
        public var pattern: Bluesky.ToolsOzoneSafelinkDefsEvent.Pattern
        public var action: Bluesky.ToolsOzoneSafelinkDefsEvent.Action
        public var reason: Bluesky.ToolsOzoneSafelinkDefsEvent.Reason
        @Named("createdBy")
        public var createdBy: String
        @Named("createdAt")
        public var createdAt: String
        public var source: String?
        public var comment: String?

        public init(
            id: Int64,
            eventType: Bluesky.ToolsOzoneSafelinkDefsEvent.EventType,
            url: String,
            pattern: Bluesky.ToolsOzoneSafelinkDefsEvent.Pattern,
            action: Bluesky.ToolsOzoneSafelinkDefsEvent.Action,
            reason: Bluesky.ToolsOzoneSafelinkDefsEvent.Reason,
            createdBy: String,
            createdAt: String,
            source: String? = nil,
            comment: String? = nil
        ) {
            self.id = id
            self.eventType = eventType
            self.url = url
            self.pattern = pattern
            self.action = action
            self.reason = reason
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.source = source
            self.comment = comment
        }
    }
}

extension Bluesky.ToolsOzoneSafelinkDefsEvent {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case addRule
        case updateRule
        case removeRule
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "addRule": .addRule
                case "updateRule": .updateRule
                case "removeRule": .removeRule
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .addRule: "addRule"
            case .updateRule: "updateRule"
            case .removeRule: "removeRule"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.ToolsOzoneSafelinkDefsEvent {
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

extension Bluesky.ToolsOzoneSafelinkDefsEvent {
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

extension Bluesky.ToolsOzoneSafelinkDefsEvent {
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
