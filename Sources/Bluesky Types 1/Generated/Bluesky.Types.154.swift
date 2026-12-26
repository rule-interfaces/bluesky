public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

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
        public var createdBy: Coder::Coder.Text<W3C.DID>
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var source: String?
        public var comment: String?

        public init(
            id: Int64,
            eventType: Bluesky.ToolsOzoneSafelinkDefsEvent.EventType,
            url: String,
            pattern: Bluesky.ToolsOzoneSafelinkDefsEvent.Pattern,
            action: Bluesky.ToolsOzoneSafelinkDefsEvent.Action,
            reason: Bluesky.ToolsOzoneSafelinkDefsEvent.Reason,
            createdBy: Coder::Coder.Text<W3C.DID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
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

extension Bluesky.ToolsOzoneSafelinkDefsEvent.EventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "addRule": .addRule
            case "updateRule": .updateRule
            case "removeRule": .removeRule
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addRule: "addRule"
        case .updateRule: "updateRule"
        case .removeRule: "removeRule"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneSafelinkDefsEvent.Pattern {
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

extension Bluesky.ToolsOzoneSafelinkDefsEvent.Action {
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

extension Bluesky.ToolsOzoneSafelinkDefsEvent.Reason {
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

extension Bluesky.ToolsOzoneSafelinkDefsEvent {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addRule
        case updateRule
        case removeRule
        case other(String)
    }
}

extension Bluesky.ToolsOzoneSafelinkDefsEvent {
    public enum Pattern: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case domain
        case url
        case other(String)
    }
}

extension Bluesky.ToolsOzoneSafelinkDefsEvent {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case warn
        case whitelist
        case other(String)
    }
}

extension Bluesky.ToolsOzoneSafelinkDefsEvent {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case csam
        case spam
        case phishing
        case none
        case other(String)
    }
}
