public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneReportDefsUnassignmentActivity: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneReportDefsUnassignmentActivity.TypeValue
        @Named("previousStatus")
        public var previousStatus: Bluesky.ToolsOzoneReportDefsUnassignmentActivity.PreviousStatus?
        @Named("nextStatus")
        public var nextStatus: Bluesky.ToolsOzoneReportDefsUnassignmentActivity.NextStatus?

        public init(previousStatus: Bluesky.ToolsOzoneReportDefsUnassignmentActivity.PreviousStatus? = nil, nextStatus: Bluesky.ToolsOzoneReportDefsUnassignmentActivity.NextStatus? = nil) {
            self.previousStatus = previousStatus
            self.nextStatus = nextStatus
            self.type = .toolsOzoneReportDefsUnassignmentActivity
        }

        private init(
            type: Bluesky.ToolsOzoneReportDefsUnassignmentActivity.TypeValue,
            previousStatus: Bluesky.ToolsOzoneReportDefsUnassignmentActivity.PreviousStatus?,
            nextStatus: Bluesky.ToolsOzoneReportDefsUnassignmentActivity.NextStatus?
        ) {
            self.type = type
            self.previousStatus = previousStatus
            self.nextStatus = nextStatus
        }
    }
}

extension Bluesky.ToolsOzoneReportDefsUnassignmentActivity.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneReportDefsUnassignmentActivity.PreviousStatus {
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

extension Bluesky.ToolsOzoneReportDefsUnassignmentActivity.NextStatus {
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

extension Bluesky.ToolsOzoneReportDefsUnassignmentActivity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneReportDefsUnassignmentActivity = "tools.ozone.report.defs#unassignmentActivity"
    }
}

extension Bluesky.ToolsOzoneReportDefsUnassignmentActivity {
    public enum PreviousStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case escalated
        case queued
        case assigned
        case other(String)
    }
}

extension Bluesky.ToolsOzoneReportDefsUnassignmentActivity {
    public enum NextStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case escalated
        case queued
        case assigned
        case other(String)
    }
}
