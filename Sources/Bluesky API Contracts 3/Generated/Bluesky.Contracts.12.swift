public import Bluesky
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_Form
import W3C_DID_JSON

extension BlueskyContracts3.Tools.Ozone {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Team: Team.Interface, Sendable {
        public protocol Interface {
            func addMember(_ request: BlueskyContracts3.Tools.Ozone.Team.Request.AddMember) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneTeamDefsMember
            func deleteMember(_ request: BlueskyContracts3.Tools.Ozone.Team.Request.DeleteMember) async throws(Bluesky.Failure)
            func listMembers(_ query: BlueskyContracts3.Tools.Ozone.Team.Request.ListMembersQuery) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Team.Reply.ListMembers
            func listOnlineMembers(
                _ query: BlueskyContracts3.Tools.Ozone.Team.Request.ListOnlineMembersQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Team.Reply.ListOnlineMembers
            func updateMember(_ request: BlueskyContracts3.Tools.Ozone.Team.Request.UpdateMember) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneTeamDefsMember
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Team: HTTP.Interface {}

extension BlueskyContracts3.Tools.Ozone.Team.AddMember: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.team.addMember"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Team.Request.AddMember.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Team.DeleteMember: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.team.deleteMember"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Team.Request.DeleteMember.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Team.ListMembers: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.team.listMembers"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Team.Request.ListMembersQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Team.ListOnlineMembers: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.team.listOnlineMembers"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Team.Request.ListOnlineMembersQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Team.UpdateMember: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.team.updateMember"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Team.Request.UpdateMember.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Team {
    public enum Request {}
}

extension BlueskyContracts3.Tools.Ozone.Team.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddMember: Hashable, Sendable, JSON.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        public var role: BlueskyContracts3.Tools.Ozone.Team.Request.AddMember.Role

        public init(did: Coder::Coder.Text<W3C.DID>, role: BlueskyContracts3.Tools.Ozone.Team.Request.AddMember.Role) {
            self.did = did
            self.role = role
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Team.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteMember: Hashable, Sendable, JSON.Coded {
        public var did: Coder::Coder.Text<W3C.DID>

        public init(did: Coder::Coder.Text<W3C.DID>) {
            self.did = did
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Team.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListMembersQuery: Hashable, Sendable, Form.Coded {
        public var q: String?
        public var disabled: Bool?
        public var roles: [String]?
        public var limit: Int64?
        public var cursor: String?

        public init(q: String? = nil, disabled: Bool? = nil, roles: [String]? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.q = q
            self.disabled = disabled
            self.roles = roles
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Team.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListOnlineMembersQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?

        public init(limit: Int64? = nil) {
            self.limit = limit
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Team.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateMember: Hashable, Sendable, JSON.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        public var disabled: Bool?
        public var role: BlueskyContracts3.Tools.Ozone.Team.Request.UpdateMember.Role?

        public init(did: Coder::Coder.Text<W3C.DID>, disabled: Bool? = nil, role: BlueskyContracts3.Tools.Ozone.Team.Request.UpdateMember.Role? = nil) {
            self.did = did
            self.disabled = disabled
            self.role = role
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Team {
    public enum Reply {}
}

extension BlueskyContracts3.Tools.Ozone.Team.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMembers: Hashable, Sendable, JSON.Coded {
        public var members: [Bluesky.ToolsOzoneTeamDefsMember]
        public var cursor: String?

        public init(members: [Bluesky.ToolsOzoneTeamDefsMember], cursor: String? = nil) {
            self.members = members
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Team.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOnlineMembers: Hashable, Sendable, JSON.Coded {
        public var members: [Bluesky.ToolsOzoneTeamListOnlineMembersOnlineMember]

        public init(members: [Bluesky.ToolsOzoneTeamListOnlineMembersOnlineMember]) {
            self.members = members
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Team.Request.AddMember.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tools.ozone.team.defs#roleAdmin": .toolsOzoneTeamDefsRoleAdmin
            case "tools.ozone.team.defs#roleModerator": .toolsOzoneTeamDefsRoleModerator
            case "tools.ozone.team.defs#roleVerifier": .toolsOzoneTeamDefsRoleVerifier
            case "tools.ozone.team.defs#roleTriage": .toolsOzoneTeamDefsRoleTriage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .toolsOzoneTeamDefsRoleAdmin: "tools.ozone.team.defs#roleAdmin"
        case .toolsOzoneTeamDefsRoleModerator: "tools.ozone.team.defs#roleModerator"
        case .toolsOzoneTeamDefsRoleVerifier: "tools.ozone.team.defs#roleVerifier"
        case .toolsOzoneTeamDefsRoleTriage: "tools.ozone.team.defs#roleTriage"
        case .other(let value): value
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Team.Request.AddMember {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case toolsOzoneTeamDefsRoleAdmin
        case toolsOzoneTeamDefsRoleModerator
        case toolsOzoneTeamDefsRoleVerifier
        case toolsOzoneTeamDefsRoleTriage
        case other(String)
    }
}

extension BlueskyContracts3.Tools.Ozone.Team.Request.UpdateMember.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tools.ozone.team.defs#roleAdmin": .toolsOzoneTeamDefsRoleAdmin
            case "tools.ozone.team.defs#roleModerator": .toolsOzoneTeamDefsRoleModerator
            case "tools.ozone.team.defs#roleVerifier": .toolsOzoneTeamDefsRoleVerifier
            case "tools.ozone.team.defs#roleTriage": .toolsOzoneTeamDefsRoleTriage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .toolsOzoneTeamDefsRoleAdmin: "tools.ozone.team.defs#roleAdmin"
        case .toolsOzoneTeamDefsRoleModerator: "tools.ozone.team.defs#roleModerator"
        case .toolsOzoneTeamDefsRoleVerifier: "tools.ozone.team.defs#roleVerifier"
        case .toolsOzoneTeamDefsRoleTriage: "tools.ozone.team.defs#roleTriage"
        case .other(let value): value
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Team.Request.UpdateMember {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case toolsOzoneTeamDefsRoleAdmin
        case toolsOzoneTeamDefsRoleModerator
        case toolsOzoneTeamDefsRoleVerifier
        case toolsOzoneTeamDefsRoleTriage
        case other(String)
    }
}
