import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneReportDefsUnassignmentActivity: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        @Named("previousStatus")
        public var previousStatus: Bluesky.ToolsOzoneReportDefsUnassignmentActivity.PreviousStatus?
        @Named("nextStatus")
        public var nextStatus: Bluesky.ToolsOzoneReportDefsUnassignmentActivity.NextStatus?

        public init(
            type: String,
            previousStatus: Bluesky.ToolsOzoneReportDefsUnassignmentActivity.PreviousStatus? = nil,
            nextStatus: Bluesky.ToolsOzoneReportDefsUnassignmentActivity.NextStatus? = nil
        ) {
            self.type = type
            self.previousStatus = previousStatus
            self.nextStatus = nextStatus
        }
    }
}

extension Bluesky.ToolsOzoneReportDefsUnassignmentActivity {
    public enum PreviousStatus: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case open
        case closed
        case escalated
        case queued
        case assigned
        case other(String)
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
        public var rawValue: String {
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
}

extension Bluesky.ToolsOzoneReportDefsUnassignmentActivity {
    public enum NextStatus: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case open
        case closed
        case escalated
        case queued
        case assigned
        case other(String)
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
        public var rawValue: String {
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
}
