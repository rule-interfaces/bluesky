public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneReportDefsAssignmentActivity: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneReportDefsAssignmentActivity.TypeValue
        @Named("previousStatus")
        public var previousStatus: Bluesky.ToolsOzoneReportDefsAssignmentActivity.PreviousStatus?

        public init(previousStatus: Bluesky.ToolsOzoneReportDefsAssignmentActivity.PreviousStatus? = nil) {
            self.previousStatus = previousStatus
            self.type = .toolsOzoneReportDefsAssignmentActivity
        }

        private init(type: Bluesky.ToolsOzoneReportDefsAssignmentActivity.TypeValue, previousStatus: Bluesky.ToolsOzoneReportDefsAssignmentActivity.PreviousStatus?) {
            self.type = type
            self.previousStatus = previousStatus
        }
    }
}

extension Bluesky.ToolsOzoneReportDefsAssignmentActivity.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneReportDefsAssignmentActivity.PreviousStatus {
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

extension Bluesky.ToolsOzoneReportDefsAssignmentActivity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneReportDefsAssignmentActivity = "tools.ozone.report.defs#assignmentActivity"
    }
}

extension Bluesky.ToolsOzoneReportDefsAssignmentActivity {
    public enum PreviousStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case escalated
        case queued
        case assigned
        case other(String)
    }
}
