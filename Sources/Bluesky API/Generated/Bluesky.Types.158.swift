import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxGetReportResolutionView: Hashable, Sendable, JSON.Coded {
        public var outcome: Bluesky.ToolsOzoneInboxGetReportResolutionView.Outcome
        @Named("resolvedAt")
        public var resolvedAt: String
        @Named("actionTaken")
        public var actionTaken: String?
        public var scope: Bluesky.ToolsOzoneInboxGetReportResolutionView.Scope?

        public init(outcome: Bluesky.ToolsOzoneInboxGetReportResolutionView.Outcome, resolvedAt: String, actionTaken: String? = nil, scope: Bluesky.ToolsOzoneInboxGetReportResolutionView.Scope? = nil)
        {
            self.outcome = outcome
            self.resolvedAt = resolvedAt
            self.actionTaken = actionTaken
            self.scope = scope
        }
    }
}

extension Bluesky.ToolsOzoneInboxGetReportResolutionView {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case actionTaken
        case noAction
        case other
        case otherValue(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "actionTaken": .actionTaken
                case "noAction": .noAction
                case "other": .other
                default: .otherValue(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .actionTaken: "actionTaken"
            case .noAction: "noAction"
            case .other: "other"
            case .otherValue(let value): value
            }
        }
    }
}

extension Bluesky.ToolsOzoneInboxGetReportResolutionView {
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
