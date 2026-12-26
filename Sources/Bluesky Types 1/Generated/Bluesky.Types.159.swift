public import Bluesky
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneServerGetConfigViewerConfig: Hashable, Sendable, JSON.Coded {
        public var role: Bluesky.ToolsOzoneServerGetConfigViewerConfig.Role?

        public init(role: Bluesky.ToolsOzoneServerGetConfigViewerConfig.Role? = nil) {
            self.role = role
        }
    }
}

extension Bluesky.ToolsOzoneServerGetConfigViewerConfig.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tools.ozone.team.defs#roleAdmin": .toolsOzoneTeamDefsRoleAdmin
            case "tools.ozone.team.defs#roleModerator": .toolsOzoneTeamDefsRoleModerator
            case "tools.ozone.team.defs#roleTriage": .toolsOzoneTeamDefsRoleTriage
            case "tools.ozone.team.defs#roleVerifier": .toolsOzoneTeamDefsRoleVerifier
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .toolsOzoneTeamDefsRoleAdmin: "tools.ozone.team.defs#roleAdmin"
        case .toolsOzoneTeamDefsRoleModerator: "tools.ozone.team.defs#roleModerator"
        case .toolsOzoneTeamDefsRoleTriage: "tools.ozone.team.defs#roleTriage"
        case .toolsOzoneTeamDefsRoleVerifier: "tools.ozone.team.defs#roleVerifier"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneServerGetConfigViewerConfig {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case toolsOzoneTeamDefsRoleAdmin
        case toolsOzoneTeamDefsRoleModerator
        case toolsOzoneTeamDefsRoleTriage
        case toolsOzoneTeamDefsRoleVerifier
        case other(String)
    }
}
