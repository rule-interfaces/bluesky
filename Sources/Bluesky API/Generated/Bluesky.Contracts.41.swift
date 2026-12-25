import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Bluesky.API.Tools.Ozone {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Safelink: Safelink.Interface, Sendable {
        public protocol Interface {
            func addRule(_ request: Bluesky.API.Tools.Ozone.Safelink.Request.AddRule) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneSafelinkDefsEvent
            func queryEvents(_ request: Bluesky.API.Tools.Ozone.Safelink.Request.QueryEvents) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Safelink.Reply.QueryEvents
            func queryRules(_ request: Bluesky.API.Tools.Ozone.Safelink.Request.QueryRules) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Safelink.Reply.QueryRules
            func removeRule(_ request: Bluesky.API.Tools.Ozone.Safelink.Request.RemoveRule) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneSafelinkDefsEvent
            func syncSource(_ request: Bluesky.API.Tools.Ozone.Safelink.Request.SyncSource) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Safelink.Reply.SyncSource
            func updateRule(_ request: Bluesky.API.Tools.Ozone.Safelink.Request.UpdateRule) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneSafelinkDefsEvent
        }
    }
}

extension Bluesky.API.Tools.Ozone.Safelink: HTTP.Interface {}

extension Bluesky.API.Tools.Ozone.Safelink.AddRule: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.safelink.addRule"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Safelink.Request.AddRule.self)
    }
}

extension Bluesky.API.Tools.Ozone.Safelink.QueryEvents: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.safelink.queryEvents"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Safelink.Request.QueryEvents.self)
    }
}

extension Bluesky.API.Tools.Ozone.Safelink.QueryRules: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.safelink.queryRules"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Safelink.Request.QueryRules.self)
    }
}

extension Bluesky.API.Tools.Ozone.Safelink.RemoveRule: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.safelink.removeRule"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Safelink.Request.RemoveRule.self)
    }
}

extension Bluesky.API.Tools.Ozone.Safelink.SyncSource: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.safelink.syncSource"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Safelink.Request.SyncSource.self)
    }
}

extension Bluesky.API.Tools.Ozone.Safelink.UpdateRule: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.safelink.updateRule"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Safelink.Request.UpdateRule.self)
    }
}

extension Bluesky.API.Tools.Ozone.Safelink {
    public enum Request {}
}

extension Bluesky.API.Tools.Ozone.Safelink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddRule: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var pattern: Bluesky.API.Tools.Ozone.Safelink.Request.AddRule.Pattern
        public var action: Bluesky.API.Tools.Ozone.Safelink.Request.AddRule.Action
        public var reason: Bluesky.API.Tools.Ozone.Safelink.Request.AddRule.Reason
        public var source: String?
        public var comment: String?
        @Named("createdBy")
        public var createdBy: String?

        public init(
            url: String,
            pattern: Bluesky.API.Tools.Ozone.Safelink.Request.AddRule.Pattern,
            action: Bluesky.API.Tools.Ozone.Safelink.Request.AddRule.Action,
            reason: Bluesky.API.Tools.Ozone.Safelink.Request.AddRule.Reason,
            source: String? = nil,
            comment: String? = nil,
            createdBy: String? = nil
        ) {
            self.url = url
            self.pattern = pattern
            self.action = action
            self.reason = reason
            self.source = source
            self.comment = comment
            self.createdBy = createdBy
        }
    }
}

extension Bluesky.API.Tools.Ozone.Safelink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryEvents: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        public var limit: Int64?
        public var urls: [String]?
        @Named("patternType")
        public var patternType: String?
        @Named("sortDirection")
        public var sortDirection: Bluesky.API.Tools.Ozone.Safelink.Request.QueryEvents.SortDirection?

        public init(
            cursor: String? = nil,
            limit: Int64? = nil,
            urls: [String]? = nil,
            patternType: String? = nil,
            sortDirection: Bluesky.API.Tools.Ozone.Safelink.Request.QueryEvents.SortDirection? = nil
        ) {
            self.cursor = cursor
            self.limit = limit
            self.urls = urls
            self.patternType = patternType
            self.sortDirection = sortDirection
        }
    }
}

extension Bluesky.API.Tools.Ozone.Safelink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryRules: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        public var limit: Int64?
        public var urls: [String]?
        @Named("patternType")
        public var patternType: String?
        public var actions: [String]?
        public var reason: String?
        public var source: String?
        @Named("createdBy")
        public var createdBy: String?
        @Named("sortDirection")
        public var sortDirection: Bluesky.API.Tools.Ozone.Safelink.Request.QueryRules.SortDirection?

        public init(
            cursor: String? = nil,
            limit: Int64? = nil,
            urls: [String]? = nil,
            patternType: String? = nil,
            actions: [String]? = nil,
            reason: String? = nil,
            source: String? = nil,
            createdBy: String? = nil,
            sortDirection: Bluesky.API.Tools.Ozone.Safelink.Request.QueryRules.SortDirection? = nil
        ) {
            self.cursor = cursor
            self.limit = limit
            self.urls = urls
            self.patternType = patternType
            self.actions = actions
            self.reason = reason
            self.source = source
            self.createdBy = createdBy
            self.sortDirection = sortDirection
        }
    }
}

extension Bluesky.API.Tools.Ozone.Safelink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveRule: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var pattern: Bluesky.API.Tools.Ozone.Safelink.Request.RemoveRule.Pattern
        public var source: String?
        public var comment: String?
        @Named("createdBy")
        public var createdBy: String?

        public init(url: String, pattern: Bluesky.API.Tools.Ozone.Safelink.Request.RemoveRule.Pattern, source: String? = nil, comment: String? = nil, createdBy: String? = nil) {
            self.url = url
            self.pattern = pattern
            self.source = source
            self.comment = comment
            self.createdBy = createdBy
        }
    }
}

extension Bluesky.API.Tools.Ozone.Safelink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyncSource: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var rules: [Bluesky.ToolsOzoneSafelinkSyncSourceSourceRule]

        public init(source: String, rules: [Bluesky.ToolsOzoneSafelinkSyncSourceSourceRule]) {
            self.source = source
            self.rules = rules
        }
    }
}

extension Bluesky.API.Tools.Ozone.Safelink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRule: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var pattern: Bluesky.API.Tools.Ozone.Safelink.Request.UpdateRule.Pattern
        public var action: Bluesky.API.Tools.Ozone.Safelink.Request.UpdateRule.Action
        public var reason: Bluesky.API.Tools.Ozone.Safelink.Request.UpdateRule.Reason
        public var source: String?
        public var comment: String?
        @Named("createdBy")
        public var createdBy: String?

        public init(
            url: String,
            pattern: Bluesky.API.Tools.Ozone.Safelink.Request.UpdateRule.Pattern,
            action: Bluesky.API.Tools.Ozone.Safelink.Request.UpdateRule.Action,
            reason: Bluesky.API.Tools.Ozone.Safelink.Request.UpdateRule.Reason,
            source: String? = nil,
            comment: String? = nil,
            createdBy: String? = nil
        ) {
            self.url = url
            self.pattern = pattern
            self.action = action
            self.reason = reason
            self.source = source
            self.comment = comment
            self.createdBy = createdBy
        }
    }
}

extension Bluesky.API.Tools.Ozone.Safelink {
    public enum Reply {}
}

extension Bluesky.API.Tools.Ozone.Safelink.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryEvents: Hashable, Sendable, JSON.Coded {
        public var events: [Bluesky.ToolsOzoneSafelinkDefsEvent]
        public var cursor: String?

        public init(events: [Bluesky.ToolsOzoneSafelinkDefsEvent], cursor: String? = nil) {
            self.events = events
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Tools.Ozone.Safelink.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryRules: Hashable, Sendable, JSON.Coded {
        public var rules: [Bluesky.ToolsOzoneSafelinkDefsUrlRule]
        public var cursor: String?

        public init(rules: [Bluesky.ToolsOzoneSafelinkDefsUrlRule], cursor: String? = nil) {
            self.rules = rules
            self.cursor = cursor
        }
    }
}

extension Bluesky.API.Tools.Ozone.Safelink.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyncSource: Hashable, Sendable, JSON.Coded {
        public var added: Int64
        public var updated: Int64
        public var removed: Int64
        public var events: Int64

        public init(added: Int64, updated: Int64, removed: Int64, events: Int64) {
            self.added = added
            self.updated = updated
            self.removed = removed
            self.events = events
        }
    }
}

extension Bluesky.API.Tools.Ozone.Safelink.Request.AddRule {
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

extension Bluesky.API.Tools.Ozone.Safelink.Request.AddRule {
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

extension Bluesky.API.Tools.Ozone.Safelink.Request.AddRule {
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

extension Bluesky.API.Tools.Ozone.Safelink.Request.QueryEvents {
    public enum SortDirection: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case asc
        case desc
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "asc": .asc
                case "desc": .desc
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .asc: "asc"
            case .desc: "desc"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.API.Tools.Ozone.Safelink.Request.QueryRules {
    public enum SortDirection: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case asc
        case desc
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "asc": .asc
                case "desc": .desc
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .asc: "asc"
            case .desc: "desc"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.API.Tools.Ozone.Safelink.Request.RemoveRule {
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

extension Bluesky.API.Tools.Ozone.Safelink.Request.UpdateRule {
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

extension Bluesky.API.Tools.Ozone.Safelink.Request.UpdateRule {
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

extension Bluesky.API.Tools.Ozone.Safelink.Request.UpdateRule {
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
