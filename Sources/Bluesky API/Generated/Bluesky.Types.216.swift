import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneReportQueryModeratorActivityActivityRow: Hashable, Sendable, JSON.Coded {
        public var source: Bluesky.ToolsOzoneReportQueryModeratorActivityActivityRow.Source
        public var id: Int64
        @Named("createdAt")
        public var createdAt: String
        @Named("createdBy")
        public var createdBy: String
        public var type: String
        public var subject: String?
        @Named("reportId")
        public var reportId: Int64?
        @Named("actionEventId")
        public var actionEventId: Int64?
        public var event: Bluesky.ToolsOzoneModerationDefsModEventView?
        public var activity: Bluesky.ToolsOzoneReportDefsReportActivityView?

        public init(
            source: Bluesky.ToolsOzoneReportQueryModeratorActivityActivityRow.Source,
            id: Int64,
            createdAt: String,
            createdBy: String,
            type: String,
            subject: String? = nil,
            reportId: Int64? = nil,
            actionEventId: Int64? = nil,
            event: Bluesky.ToolsOzoneModerationDefsModEventView? = nil,
            activity: Bluesky.ToolsOzoneReportDefsReportActivityView? = nil
        ) {
            self.source = source
            self.id = id
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.type = type
            self.subject = subject
            self.reportId = reportId
            self.actionEventId = actionEventId
            self.event = event
            self.activity = activity
        }
    }
}

extension Bluesky.ToolsOzoneReportQueryModeratorActivityActivityRow {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case event
        case activity
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "event": .event
                case "activity": .activity
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .event: "event"
            case .activity: "activity"
            case .other(let value): value
            }
        }
    }
}
