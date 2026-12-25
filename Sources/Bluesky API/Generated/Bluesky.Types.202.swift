import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneQueueDefsAssignmentView: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var did: String
        public var queue: Bluesky.ToolsOzoneQueueDefsQueueView
        @Named("startAt")
        public var startAt: String
        public var moderator: Bluesky.ToolsOzoneTeamDefsMember?
        @Named("endAt")
        public var endAt: String?

        public init(id: Int64, did: String, queue: Bluesky.ToolsOzoneQueueDefsQueueView, startAt: String, moderator: Bluesky.ToolsOzoneTeamDefsMember? = nil, endAt: String? = nil) {
            self.id = id
            self.did = did
            self.queue = queue
            self.startAt = startAt
            self.moderator = moderator
            self.endAt = endAt
        }
    }
}
