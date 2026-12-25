import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneTeamListOnlineMembersOnlineMember: Hashable, Sendable, JSON.Coded {
        public var did: String
        @Named("lastActive")
        public var lastActive: String

        public init(did: String, lastActive: String) {
            self.did = did
            self.lastActive = lastActive
        }
    }
}
