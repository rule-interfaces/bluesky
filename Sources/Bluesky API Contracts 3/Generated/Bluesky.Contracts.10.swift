public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_Form
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
import Coder_Macros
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

extension BlueskyContracts3.Tools.Ozone {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Setting: Setting.Interface, Sendable {
        public protocol Interface {
            func listOptions(_ query: BlueskyContracts3.Tools.Ozone.Setting.Request.ListOptionsQuery) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Setting.Reply.ListOptions
            func removeOptions(_ request: BlueskyContracts3.Tools.Ozone.Setting.Request.RemoveOptions) async throws(Bluesky.Failure) -> JSON
            func upsertOption(_ request: BlueskyContracts3.Tools.Ozone.Setting.Request.UpsertOption) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Setting.Reply.UpsertOption
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Setting: HTTP.Interface {}

extension BlueskyContracts3.Tools.Ozone.Setting.ListOptions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.setting.listOptions"
        HTTP.Query.form(BlueskyContracts3.Tools.Ozone.Setting.Request.ListOptionsQuery.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Setting.RemoveOptions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.setting.removeOptions"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Setting.Request.RemoveOptions.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Setting.UpsertOption: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.setting.upsertOption"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Setting.Request.UpsertOption.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Setting {
    public enum Request {}
}

extension BlueskyContracts3.Tools.Ozone.Setting.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListOptionsQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?
        public var scope: String?
        public var prefix: String?
        public var keys: [Coder::Coder.Text<Bluesky.ATProtocol.NSID>]?

        public init(limit: Int64? = nil, cursor: String? = nil, scope: String? = nil, prefix: String? = nil, keys: [Coder::Coder.Text<Bluesky.ATProtocol.NSID>]? = nil) {
            self.limit = limit
            self.cursor = cursor
            self.scope = scope
            self.prefix = prefix
            self.keys = keys
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Setting.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveOptions: Hashable, Sendable, JSON.Coded {
        public var keys: [Coder::Coder.Text<Bluesky.ATProtocol.NSID>]
        public var scope: BlueskyContracts3.Tools.Ozone.Setting.Request.RemoveOptions.Scope

        public init(keys: [Coder::Coder.Text<Bluesky.ATProtocol.NSID>], scope: BlueskyContracts3.Tools.Ozone.Setting.Request.RemoveOptions.Scope) {
            self.keys = keys
            self.scope = scope
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Setting.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertOption: Hashable, Sendable, JSON.Coded {
        public var key: Coder::Coder.Text<Bluesky.ATProtocol.NSID>
        public var scope: BlueskyContracts3.Tools.Ozone.Setting.Request.UpsertOption.Scope
        public var value: JSON
        public var description: String?
        @Named("managerRole")
        public var managerRole: BlueskyContracts3.Tools.Ozone.Setting.Request.UpsertOption.ManagerRole?

        public init(
            key: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
            scope: BlueskyContracts3.Tools.Ozone.Setting.Request.UpsertOption.Scope,
            value: JSON,
            description: String? = nil,
            managerRole: BlueskyContracts3.Tools.Ozone.Setting.Request.UpsertOption.ManagerRole? = nil
        ) {
            self.key = key
            self.scope = scope
            self.value = value
            self.description = description
            self.managerRole = managerRole
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Setting {
    public enum Reply {}
}

extension BlueskyContracts3.Tools.Ozone.Setting.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOptions: Hashable, Sendable, JSON.Coded {
        public var options: [Bluesky.ToolsOzoneSettingDefsOption]
        public var cursor: String?

        public init(options: [Bluesky.ToolsOzoneSettingDefsOption], cursor: String? = nil) {
            self.options = options
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Setting.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertOption: Hashable, Sendable, JSON.Coded {
        public var option: Bluesky.ToolsOzoneSettingDefsOption

        public init(option: Bluesky.ToolsOzoneSettingDefsOption) {
            self.option = option
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Setting.Request.RemoveOptions.Scope {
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

extension BlueskyContracts3.Tools.Ozone.Setting.Request.RemoveOptions {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instance
        case personal
        case other(String)
    }
}

extension BlueskyContracts3.Tools.Ozone.Setting.Request.UpsertOption.Scope {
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

extension BlueskyContracts3.Tools.Ozone.Setting.Request.UpsertOption.ManagerRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tools.ozone.team.defs#roleModerator": .toolsOzoneTeamDefsRoleModerator
            case "tools.ozone.team.defs#roleTriage": .toolsOzoneTeamDefsRoleTriage
            case "tools.ozone.team.defs#roleVerifier": .toolsOzoneTeamDefsRoleVerifier
            case "tools.ozone.team.defs#roleAdmin": .toolsOzoneTeamDefsRoleAdmin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .toolsOzoneTeamDefsRoleModerator: "tools.ozone.team.defs#roleModerator"
        case .toolsOzoneTeamDefsRoleTriage: "tools.ozone.team.defs#roleTriage"
        case .toolsOzoneTeamDefsRoleVerifier: "tools.ozone.team.defs#roleVerifier"
        case .toolsOzoneTeamDefsRoleAdmin: "tools.ozone.team.defs#roleAdmin"
        case .other(let value): value
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Setting.Request.UpsertOption {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instance
        case personal
        case other(String)
    }
}

extension BlueskyContracts3.Tools.Ozone.Setting.Request.UpsertOption {
    public enum ManagerRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case toolsOzoneTeamDefsRoleModerator
        case toolsOzoneTeamDefsRoleTriage
        case toolsOzoneTeamDefsRoleVerifier
        case toolsOzoneTeamDefsRoleAdmin
        case other(String)
    }
}
