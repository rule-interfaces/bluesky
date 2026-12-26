public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneReportDefsNoteActivity: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneReportDefsNoteActivity.TypeValue

        public init() {
            self.type = .toolsOzoneReportDefsNoteActivity
        }

        private init(type: Bluesky.ToolsOzoneReportDefsNoteActivity.TypeValue) {
            self.type = type
        }
    }
}

extension Bluesky.ToolsOzoneReportDefsNoteActivity.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneReportDefsNoteActivity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneReportDefsNoteActivity = "tools.ozone.report.defs#noteActivity"
    }
}
