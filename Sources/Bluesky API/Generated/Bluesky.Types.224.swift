import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneSettingDefsOption: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var did: String
        public var value: JSON
        public var scope: Bluesky.ToolsOzoneSettingDefsOption.Scope
        @Named("createdBy")
        public var createdBy: String
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String
        public var description: String?
        @Named("createdAt")
        public var createdAt: String?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("managerRole")
        public var managerRole: Bluesky.ToolsOzoneSettingDefsOption.ManagerRole?

        public init(
            key: String,
            did: String,
            value: JSON,
            scope: Bluesky.ToolsOzoneSettingDefsOption.Scope,
            createdBy: String,
            lastUpdatedBy: String,
            description: String? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            managerRole: Bluesky.ToolsOzoneSettingDefsOption.ManagerRole? = nil
        ) {
            self.key = key
            self.did = did
            self.value = value
            self.scope = scope
            self.createdBy = createdBy
            self.lastUpdatedBy = lastUpdatedBy
            self.description = description
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.managerRole = managerRole
        }
    }
}

extension Bluesky.ToolsOzoneSettingDefsOption {
    public enum ManagerRole: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case toolsOzoneTeamDefsRoleModerator
        case toolsOzoneTeamDefsRoleTriage
        case toolsOzoneTeamDefsRoleAdmin
        case toolsOzoneTeamDefsRoleVerifier
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "tools.ozone.team.defs#roleModerator": .toolsOzoneTeamDefsRoleModerator
                case "tools.ozone.team.defs#roleTriage": .toolsOzoneTeamDefsRoleTriage
                case "tools.ozone.team.defs#roleAdmin": .toolsOzoneTeamDefsRoleAdmin
                case "tools.ozone.team.defs#roleVerifier": .toolsOzoneTeamDefsRoleVerifier
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .toolsOzoneTeamDefsRoleModerator: "tools.ozone.team.defs#roleModerator"
            case .toolsOzoneTeamDefsRoleTriage: "tools.ozone.team.defs#roleTriage"
            case .toolsOzoneTeamDefsRoleAdmin: "tools.ozone.team.defs#roleAdmin"
            case .toolsOzoneTeamDefsRoleVerifier: "tools.ozone.team.defs#roleVerifier"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.ToolsOzoneSettingDefsOption {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case instance
        case personal
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "instance": .instance
                case "personal": .personal
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .instance: "instance"
            case .personal: "personal"
            case .other(let value): value
            }
        }
    }
}
