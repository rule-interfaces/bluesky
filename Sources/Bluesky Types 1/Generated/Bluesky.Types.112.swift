public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxGetReportResolutionView: Hashable, Sendable, JSON.Coded {
        public var outcome: Bluesky.ToolsOzoneInboxGetReportResolutionView.Outcome
        @Named("resolvedAt")
        public var resolvedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("actionTaken")
        public var actionTaken: String?
        public var scope: Bluesky.ToolsOzoneInboxGetReportResolutionView.Scope?

        public init(
            outcome: Bluesky.ToolsOzoneInboxGetReportResolutionView.Outcome,
            resolvedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            actionTaken: String? = nil,
            scope: Bluesky.ToolsOzoneInboxGetReportResolutionView.Scope? = nil
        ) {
            self.outcome = outcome
            self.resolvedAt = resolvedAt
            self.actionTaken = actionTaken
            self.scope = scope
        }
    }
}

extension Bluesky.ToolsOzoneInboxGetReportResolutionView.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "actionTaken": .actionTaken
            case "noAction": .noAction
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .actionTaken: "actionTaken"
        case .noAction: "noAction"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneInboxGetReportResolutionView.Scope {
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

extension Bluesky.ToolsOzoneInboxGetReportResolutionView {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case actionTaken
        case noAction
        case other
        case otherValue(String)
    }
}

extension Bluesky.ToolsOzoneInboxGetReportResolutionView {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case network
        case app
        case labelOnly
        case other(String)
    }
}
