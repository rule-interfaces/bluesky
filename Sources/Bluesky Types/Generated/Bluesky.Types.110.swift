public import Bluesky
public import Bluesky_Types_1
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
    public struct ToolsOzoneReportDefsReportActivityView: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        @Named("reportId")
        public var reportId: Int64
        public var activity: Bluesky.ToolsOzoneReportDefsReportActivityView.Activity
        @Named("isAutomated")
        public var isAutomated: Bool
        @Named("createdBy")
        public var createdBy: Coder::Coder.Text<W3C.DID>
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("internalNote")
        public var internalNote: String?
        @Named("publicNote")
        public var publicNote: String?
        public var meta: JSON?
        public var moderator: Bluesky.ToolsOzoneTeamDefsMember?
        public var report: Bluesky.ToolsOzoneReportDefsReportView?

        public init(
            id: Int64,
            reportId: Int64,
            activity: Bluesky.ToolsOzoneReportDefsReportActivityView.Activity,
            isAutomated: Bool,
            createdBy: Coder::Coder.Text<W3C.DID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            internalNote: String? = nil,
            publicNote: String? = nil,
            meta: JSON? = nil,
            moderator: Bluesky.ToolsOzoneTeamDefsMember? = nil,
            report: Bluesky.ToolsOzoneReportDefsReportView? = nil
        ) {
            self.id = id
            self.reportId = reportId
            self.activity = activity
            self.isAutomated = isAutomated
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.internalNote = internalNote
            self.publicNote = publicNote
            self.meta = meta
            self.moderator = moderator
            self.report = report
        }
    }
}

extension Bluesky.ToolsOzoneReportDefsReportActivityView.Activity {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("tools.ozone.report.defs#queueActivity") {
                    return .toolsOzoneReportDefsQueueActivity(try Bluesky.ToolsOzoneReportDefsQueueActivity.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.report.defs#assignmentActivity") {
                    return .toolsOzoneReportDefsAssignmentActivity(try Bluesky.ToolsOzoneReportDefsAssignmentActivity.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.report.defs#unassignmentActivity") {
                    return .toolsOzoneReportDefsUnassignmentActivity(try Bluesky.ToolsOzoneReportDefsUnassignmentActivity.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.report.defs#escalationActivity") {
                    return .toolsOzoneReportDefsEscalationActivity(try Bluesky.ToolsOzoneReportDefsEscalationActivity.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.report.defs#closeActivity") {
                    return .toolsOzoneReportDefsCloseActivity(try Bluesky.ToolsOzoneReportDefsCloseActivity.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.report.defs#reopenActivity") {
                    return .toolsOzoneReportDefsReopenActivity(try Bluesky.ToolsOzoneReportDefsReopenActivity.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("tools.ozone.report.defs#noteActivity") {
                    return .toolsOzoneReportDefsNoteActivity(try Bluesky.ToolsOzoneReportDefsNoteActivity.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .toolsOzoneReportDefsQueueActivity(let value): try Bluesky.ToolsOzoneReportDefsQueueActivity.coder.json(value)
                case .toolsOzoneReportDefsAssignmentActivity(let value): try Bluesky.ToolsOzoneReportDefsAssignmentActivity.coder.json(value)
                case .toolsOzoneReportDefsUnassignmentActivity(let value): try Bluesky.ToolsOzoneReportDefsUnassignmentActivity.coder.json(value)
                case .toolsOzoneReportDefsEscalationActivity(let value): try Bluesky.ToolsOzoneReportDefsEscalationActivity.coder.json(value)
                case .toolsOzoneReportDefsCloseActivity(let value): try Bluesky.ToolsOzoneReportDefsCloseActivity.coder.json(value)
                case .toolsOzoneReportDefsReopenActivity(let value): try Bluesky.ToolsOzoneReportDefsReopenActivity.coder.json(value)
                case .toolsOzoneReportDefsNoteActivity(let value): try Bluesky.ToolsOzoneReportDefsNoteActivity.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Bluesky.ToolsOzoneReportDefsReportActivityView {
    public enum Activity: Hashable, Sendable, JSON.Coded {
        indirect case toolsOzoneReportDefsQueueActivity(Bluesky.ToolsOzoneReportDefsQueueActivity)
        indirect case toolsOzoneReportDefsAssignmentActivity(Bluesky.ToolsOzoneReportDefsAssignmentActivity)
        indirect case toolsOzoneReportDefsUnassignmentActivity(Bluesky.ToolsOzoneReportDefsUnassignmentActivity)
        indirect case toolsOzoneReportDefsEscalationActivity(Bluesky.ToolsOzoneReportDefsEscalationActivity)
        indirect case toolsOzoneReportDefsCloseActivity(Bluesky.ToolsOzoneReportDefsCloseActivity)
        indirect case toolsOzoneReportDefsReopenActivity(Bluesky.ToolsOzoneReportDefsReopenActivity)
        indirect case toolsOzoneReportDefsNoteActivity(Bluesky.ToolsOzoneReportDefsNoteActivity)
        case other(JSON)
    }
}
