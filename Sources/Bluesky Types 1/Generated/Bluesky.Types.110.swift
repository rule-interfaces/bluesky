public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxDefsEnforcementView: Hashable, Sendable, JSON.Coded {
        public var state: Bluesky.ToolsOzoneInboxDefsEnforcementView.State
        public var scope: Bluesky.ToolsOzoneInboxDefsEnforcementView.Scope?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var labels: [String]?

        public init(
            state: Bluesky.ToolsOzoneInboxDefsEnforcementView.State,
            scope: Bluesky.ToolsOzoneInboxDefsEnforcementView.Scope? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            labels: [String]? = nil
        ) {
            self.state = state
            self.scope = scope
            self.expiresAt = expiresAt
            self.labels = labels
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsEnforcementView.State {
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

    public var rawValue: String { description }

    public var description: String {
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

extension Bluesky.ToolsOzoneInboxDefsEnforcementView.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "network": .network
            case "app": .app
            case "labelOnly": .labelOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .network: "network"
        case .app: "app"
        case .labelOnly: "labelOnly"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneInboxDefsEnforcementView {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case labeled
        case removed
        case suspended
        case takendown
        case other(String)
    }
}

extension Bluesky.ToolsOzoneInboxDefsEnforcementView {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case network
        case app
        case labelOnly
        case other(String)
    }
}
