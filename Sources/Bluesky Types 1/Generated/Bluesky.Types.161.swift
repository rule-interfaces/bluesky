public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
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
    public struct ToolsOzoneSettingDefsOption: Hashable, Sendable, JSON.Coded {
        public var key: Coder::Coder.Text<Bluesky.ATProtocol.NSID>
        public var did: Coder::Coder.Text<W3C.DID>
        public var value: JSON
        public var scope: Bluesky.ToolsOzoneSettingDefsOption.Scope
        @Named("createdBy")
        public var createdBy: Coder::Coder.Text<W3C.DID>
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: Coder::Coder.Text<W3C.DID>
        public var description: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("managerRole")
        public var managerRole: Bluesky.ToolsOzoneSettingDefsOption.ManagerRole?

        public init(
            key: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
            did: Coder::Coder.Text<W3C.DID>,
            value: JSON,
            scope: Bluesky.ToolsOzoneSettingDefsOption.Scope,
            createdBy: Coder::Coder.Text<W3C.DID>,
            lastUpdatedBy: Coder::Coder.Text<W3C.DID>,
            description: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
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

extension Bluesky.ToolsOzoneSettingDefsOption.ManagerRole {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .toolsOzoneTeamDefsRoleModerator: "tools.ozone.team.defs#roleModerator"
        case .toolsOzoneTeamDefsRoleTriage: "tools.ozone.team.defs#roleTriage"
        case .toolsOzoneTeamDefsRoleAdmin: "tools.ozone.team.defs#roleAdmin"
        case .toolsOzoneTeamDefsRoleVerifier: "tools.ozone.team.defs#roleVerifier"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneSettingDefsOption.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "instance": .instance
            case "personal": .personal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .instance: "instance"
        case .personal: "personal"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneSettingDefsOption {
    public enum ManagerRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case toolsOzoneTeamDefsRoleModerator
        case toolsOzoneTeamDefsRoleTriage
        case toolsOzoneTeamDefsRoleAdmin
        case toolsOzoneTeamDefsRoleVerifier
        case other(String)
    }
}

extension Bluesky.ToolsOzoneSettingDefsOption {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instance
        case personal
        case other(String)
    }
}
