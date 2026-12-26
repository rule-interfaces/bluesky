public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneReportDefsReopenActivity: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneReportDefsReopenActivity.TypeValue
        @Named("previousStatus")
        public var previousStatus: Bluesky.ToolsOzoneReportDefsReopenActivity.PreviousStatus?

        public init(previousStatus: Bluesky.ToolsOzoneReportDefsReopenActivity.PreviousStatus? = nil) {
            self.previousStatus = previousStatus
            self.type = .toolsOzoneReportDefsReopenActivity
        }

        private init(type: Bluesky.ToolsOzoneReportDefsReopenActivity.TypeValue, previousStatus: Bluesky.ToolsOzoneReportDefsReopenActivity.PreviousStatus?) {
            self.type = type
            self.previousStatus = previousStatus
        }
    }
}

extension Bluesky.ToolsOzoneReportDefsReopenActivity.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneReportDefsReopenActivity.PreviousStatus {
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

extension Bluesky.ToolsOzoneReportDefsReopenActivity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneReportDefsReopenActivity = "tools.ozone.report.defs#reopenActivity"
    }
}

extension Bluesky.ToolsOzoneReportDefsReopenActivity {
    public enum PreviousStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case escalated
        case queued
        case assigned
        case other(String)
    }
}
