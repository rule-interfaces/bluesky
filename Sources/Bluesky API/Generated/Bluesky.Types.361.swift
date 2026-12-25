import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneReportDefsReportAssignment: Hashable, Sendable, JSON.Coded {
        public var did: String
        @Named("assignedAt")
        public var assignedAt: String
        public var moderator: Bluesky.ToolsOzoneTeamDefsMember?

        public init(did: String, assignedAt: String, moderator: Bluesky.ToolsOzoneTeamDefsMember? = nil) {
            self.did = did
            self.assignedAt = assignedAt
            self.moderator = moderator
        }
    }
}
