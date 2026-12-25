import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxDefsEnforcementView: Hashable, Sendable, JSON.Coded {
        public var state: Bluesky.ToolsOzoneInboxDefsEnforcementView.State
        public var scope: Bluesky.ToolsOzoneInboxDefsEnforcementView.Scope?
        @Named("expiresAt")
        public var expiresAt: String?
        public var labels: [String]?

        public init(state: Bluesky.ToolsOzoneInboxDefsEnforcementView.State, scope: Bluesky.ToolsOzoneInboxDefsEnforcementView.Scope? = nil, expiresAt: String? = nil, labels: [String]? = nil) {
            self.state = state
            self.scope = scope
            self.expiresAt = expiresAt
            self.labels = labels
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsEnforcementView {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case labeled
        case removed
        case suspended
        case takendown
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "none": .none
                case "labeled": .labeled
                case "removed": .removed
                case "suspended": .suspended
                case "takendown": .takendown
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .none: "none"
            case .labeled: "labeled"
            case .removed: "removed"
            case .suspended: "suspended"
            case .takendown: "takendown"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsEnforcementView {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case network
        case app
        case labelOnly
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "network": .network
                case "app": .app
                case "labelOnly": .labelOnly
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .network: "network"
            case .app: "app"
            case .labelOnly: "labelOnly"
            case .other(let value): value
            }
        }
    }
}
