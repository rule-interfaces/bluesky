import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneTeamDefsMember: Hashable, Sendable, JSON.Coded {
        public var did: String
        public var role: Bluesky.ToolsOzoneTeamDefsMember.Role
        public var disabled: Bool?
        public var profile: Bluesky.AppBskyActorDefsProfileViewDetailed?
        @Named("createdAt")
        public var createdAt: String?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String?

        public init(
            did: String,
            role: Bluesky.ToolsOzoneTeamDefsMember.Role,
            disabled: Bool? = nil,
            profile: Bluesky.AppBskyActorDefsProfileViewDetailed? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            lastUpdatedBy: String? = nil
        ) {
            self.did = did
            self.role = role
            self.disabled = disabled
            self.profile = profile
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.lastUpdatedBy = lastUpdatedBy
        }
    }
}

extension Bluesky.ToolsOzoneTeamDefsMember {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case toolsOzoneTeamDefsRoleAdmin
        case toolsOzoneTeamDefsRoleModerator
        case toolsOzoneTeamDefsRoleTriage
        case toolsOzoneTeamDefsRoleVerifier
        case other(String)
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
        public var rawValue: String {
            switch self {
            case .toolsOzoneTeamDefsRoleAdmin: "tools.ozone.team.defs#roleAdmin"
            case .toolsOzoneTeamDefsRoleModerator: "tools.ozone.team.defs#roleModerator"
            case .toolsOzoneTeamDefsRoleTriage: "tools.ozone.team.defs#roleTriage"
            case .toolsOzoneTeamDefsRoleVerifier: "tools.ozone.team.defs#roleVerifier"
            case .other(let value): value
            }
        }
    }
}
