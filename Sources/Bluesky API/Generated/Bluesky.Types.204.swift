import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneReportDefsAssignmentView: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var did: String
        @Named("reportId")
        public var reportId: Int64
        @Named("startAt")
        public var startAt: String
        public var moderator: Bluesky.ToolsOzoneTeamDefsMember?
        public var queue: Bluesky.ToolsOzoneQueueDefsQueueView?
        @Named("endAt")
        public var endAt: String?

        public init(
            id: Int64,
            did: String,
            reportId: Int64,
            startAt: String,
            moderator: Bluesky.ToolsOzoneTeamDefsMember? = nil,
            queue: Bluesky.ToolsOzoneQueueDefsQueueView? = nil,
            endAt: String? = nil
        ) {
            self.id = id
            self.did = did
            self.reportId = reportId
            self.startAt = startAt
            self.moderator = moderator
            self.queue = queue
            self.endAt = endAt
        }
    }
}
