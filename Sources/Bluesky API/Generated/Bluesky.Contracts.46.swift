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

extension Bluesky.API.Tools.Ozone {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Team: Team.Interface, Sendable {
        public protocol Interface {
            func addMember(_ request: Bluesky.API.Tools.Ozone.Team.Request.AddMember) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneTeamDefsMember
            func deleteMember(_ request: Bluesky.API.Tools.Ozone.Team.Request.DeleteMember) async throws(Bluesky.Failure)
            func listMembers(_ query: Bluesky.API.Tools.Ozone.Team.Request.ListMembersQuery) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Team.Reply.ListMembers
            func listOnlineMembers(_ query: Bluesky.API.Tools.Ozone.Team.Request.ListOnlineMembersQuery) async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Team.Reply.ListOnlineMembers
            func updateMember(_ request: Bluesky.API.Tools.Ozone.Team.Request.UpdateMember) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneTeamDefsMember
        }
    }
}

extension Bluesky.API.Tools.Ozone.Team: HTTP.Interface {}

extension Bluesky.API.Tools.Ozone.Team.AddMember: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.team.addMember"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Team.Request.AddMember.self)
    }
}

extension Bluesky.API.Tools.Ozone.Team.DeleteMember: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.team.deleteMember"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Team.Request.DeleteMember.self)
    }
}

extension Bluesky.API.Tools.Ozone.Team.ListMembers: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.team.listMembers"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Team.Request.ListMembersQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Team.ListOnlineMembers: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.team.listOnlineMembers"
        HTTP.Query.form(Bluesky.API.Tools.Ozone.Team.Request.ListOnlineMembersQuery.self)
    }
}

extension Bluesky.API.Tools.Ozone.Team.UpdateMember: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.team.updateMember"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Team.Request.UpdateMember.self)
    }
}

extension Bluesky.API.Tools.Ozone.Team {
    public enum Request {}
}

extension Bluesky.API.Tools.Ozone.Team.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddMember: Hashable, Sendable, JSON.Coded {
        public var did: String
        public var role: Bluesky.API.Tools.Ozone.Team.Request.AddMember.Role

        public init(did: String, role: Bluesky.API.Tools.Ozone.Team.Request.AddMember.Role) {
            self.did = did
            self.role = role
        }
    }
}

extension Bluesky.API.Tools.Ozone.Team.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteMember: Hashable, Sendable, JSON.Coded {
        public var did: String

        public init(did: String) {
            self.did = did
        }
    }
}

extension Bluesky.API.Tools.Ozone.Team.Request {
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

extension Bluesky.API.Tools.Ozone.Team.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListOnlineMembersQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?

        public init(limit: Int64? = nil) {
            self.limit = limit
        }
    }
}

extension Bluesky.API.Tools.Ozone.Team.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateMember: Hashable, Sendable, JSON.Coded {
        public var did: String
        public var disabled: Bool?
        public var role: Bluesky.API.Tools.Ozone.Team.Request.UpdateMember.Role?

        public init(did: String, disabled: Bool? = nil, role: Bluesky.API.Tools.Ozone.Team.Request.UpdateMember.Role? = nil) {
            self.did = did
            self.disabled = disabled
            self.role = role
        }
    }
}

extension Bluesky.API.Tools.Ozone.Team {
    public enum Reply {}
}

extension Bluesky.API.Tools.Ozone.Team.Reply {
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

extension Bluesky.API.Tools.Ozone.Team.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOnlineMembers: Hashable, Sendable, JSON.Coded {
        public var members: [Bluesky.ToolsOzoneTeamListOnlineMembersOnlineMember]

        public init(members: [Bluesky.ToolsOzoneTeamListOnlineMembersOnlineMember]) {
            self.members = members
        }
    }
}

extension Bluesky.API.Tools.Ozone.Team.Request.AddMember {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case toolsOzoneTeamDefsRoleAdmin
        case toolsOzoneTeamDefsRoleModerator
        case toolsOzoneTeamDefsRoleVerifier
        case toolsOzoneTeamDefsRoleTriage
        case other(String)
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
        public var rawValue: String {
            switch self {
            case .toolsOzoneTeamDefsRoleAdmin: "tools.ozone.team.defs#roleAdmin"
            case .toolsOzoneTeamDefsRoleModerator: "tools.ozone.team.defs#roleModerator"
            case .toolsOzoneTeamDefsRoleVerifier: "tools.ozone.team.defs#roleVerifier"
            case .toolsOzoneTeamDefsRoleTriage: "tools.ozone.team.defs#roleTriage"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.API.Tools.Ozone.Team.Request.UpdateMember {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case toolsOzoneTeamDefsRoleAdmin
        case toolsOzoneTeamDefsRoleModerator
        case toolsOzoneTeamDefsRoleVerifier
        case toolsOzoneTeamDefsRoleTriage
        case other(String)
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
        public var rawValue: String {
            switch self {
            case .toolsOzoneTeamDefsRoleAdmin: "tools.ozone.team.defs#roleAdmin"
            case .toolsOzoneTeamDefsRoleModerator: "tools.ozone.team.defs#roleModerator"
            case .toolsOzoneTeamDefsRoleVerifier: "tools.ozone.team.defs#roleVerifier"
            case .toolsOzoneTeamDefsRoleTriage: "tools.ozone.team.defs#roleTriage"
            case .other(let value): value
            }
        }
    }
}
