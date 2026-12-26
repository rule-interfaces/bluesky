public import Bluesky
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxGetReportRecordStatus: Hashable, Sendable, JSON.Coded {
        public var takendown: Bool
        public var deleted: Bool?

        public init(takendown: Bool, deleted: Bool? = nil) {
            self.takendown = takendown
            self.deleted = deleted
        }
    }
}
