public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneReportDefsEscalationActivity: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneReportDefsEscalationActivity.TypeValue
        @Named("previousStatus")
        public var previousStatus: Bluesky.ToolsOzoneReportDefsEscalationActivity.PreviousStatus?

        public init(previousStatus: Bluesky.ToolsOzoneReportDefsEscalationActivity.PreviousStatus? = nil) {
            self.previousStatus = previousStatus
            self.type = .toolsOzoneReportDefsEscalationActivity
        }

        private init(type: Bluesky.ToolsOzoneReportDefsEscalationActivity.TypeValue, previousStatus: Bluesky.ToolsOzoneReportDefsEscalationActivity.PreviousStatus?) {
            self.type = type
            self.previousStatus = previousStatus
        }
    }
}

extension Bluesky.ToolsOzoneReportDefsEscalationActivity.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneReportDefsEscalationActivity.PreviousStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "closed": .closed
            case "escalated": .escalated
            case "queued": .queued
            case "assigned": .assigned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .closed: "closed"
        case .escalated: "escalated"
        case .queued: "queued"
        case .assigned: "assigned"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneReportDefsEscalationActivity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneReportDefsEscalationActivity = "tools.ozone.report.defs#escalationActivity"
    }
}

extension Bluesky.ToolsOzoneReportDefsEscalationActivity {
    public enum PreviousStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case escalated
        case queued
        case assigned
        case other(String)
    }
}
