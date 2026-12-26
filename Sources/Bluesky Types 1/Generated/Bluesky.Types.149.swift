public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneReportDefsCloseActivity: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneReportDefsCloseActivity.TypeValue
        @Named("previousStatus")
        public var previousStatus: Bluesky.ToolsOzoneReportDefsCloseActivity.PreviousStatus?

        public init(previousStatus: Bluesky.ToolsOzoneReportDefsCloseActivity.PreviousStatus? = nil) {
            self.previousStatus = previousStatus
            self.type = .toolsOzoneReportDefsCloseActivity
        }

        private init(type: Bluesky.ToolsOzoneReportDefsCloseActivity.TypeValue, previousStatus: Bluesky.ToolsOzoneReportDefsCloseActivity.PreviousStatus?) {
            self.type = type
            self.previousStatus = previousStatus
        }
    }
}

extension Bluesky.ToolsOzoneReportDefsCloseActivity.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneReportDefsCloseActivity.PreviousStatus {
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

extension Bluesky.ToolsOzoneReportDefsCloseActivity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneReportDefsCloseActivity = "tools.ozone.report.defs#closeActivity"
    }
}

extension Bluesky.ToolsOzoneReportDefsCloseActivity {
    public enum PreviousStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case escalated
        case queued
        case assigned
        case other(String)
    }
}
