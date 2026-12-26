public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneReportQueryModeratorActivityActivityRow: Hashable, Sendable, JSON.Coded {
        public var source: Bluesky.ToolsOzoneReportQueryModeratorActivityActivityRow.Source
        public var id: Int64
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("createdBy")
        public var createdBy: Coder::Coder.Text<W3C.DID>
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
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: Coder::Coder.Text<W3C.DID>,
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

extension Bluesky.ToolsOzoneReportQueryModeratorActivityActivityRow.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "event": .event
            case "activity": .activity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .event: "event"
        case .activity: "activity"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneReportQueryModeratorActivityActivityRow {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case event
        case activity
        case other(String)
    }
}
