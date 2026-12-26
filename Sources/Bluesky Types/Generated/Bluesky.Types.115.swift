public import Bluesky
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
    public struct ToolsOzoneTeamDefsMember: Hashable, Sendable, JSON.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        public var role: Bluesky.ToolsOzoneTeamDefsMember.Role
        public var disabled: Bool?
        public var profile: Bluesky.AppBskyActorDefsProfileViewDetailed?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String?

        public init(
            did: Coder::Coder.Text<W3C.DID>,
            role: Bluesky.ToolsOzoneTeamDefsMember.Role,
            disabled: Bool? = nil,
            profile: Bluesky.AppBskyActorDefsProfileViewDetailed? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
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

extension Bluesky.ToolsOzoneTeamDefsMember.Role {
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

extension Bluesky.ToolsOzoneTeamDefsMember {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case toolsOzoneTeamDefsRoleAdmin
        case toolsOzoneTeamDefsRoleModerator
        case toolsOzoneTeamDefsRoleTriage
        case toolsOzoneTeamDefsRoleVerifier
        case other(String)
    }
}
