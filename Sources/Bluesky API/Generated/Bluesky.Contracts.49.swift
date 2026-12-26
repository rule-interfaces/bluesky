public import Bluesky
public import Bluesky_API_Contracts_3
public import Bluesky_AT_Protocol
public import Bluesky_Types
public import Coder
public import JSON

extension Bluesky.Path.Tools.Ozone {
    public struct Setting: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Tools.Ozone {
    public var setting: Bluesky.Path.Tools.Ozone.Setting { .init(contract: contract) }
}

extension Bluesky.Path.Tools.Ozone.Setting {
    public func listOptions(
        limit: Int64? = nil,
        cursor: String? = nil,
        scope: String? = nil,
        prefix: String? = nil,
        keys: [Coder::Coder.Text<Bluesky.ATProtocol.NSID>]? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Setting.Reply.ListOptions {
        try await self.contract.tools.ozone.setting.listOptions(BlueskyContracts3.Tools.Ozone.Setting.Request.ListOptionsQuery(limit: limit, cursor: cursor, scope: scope, prefix: prefix, keys: keys))
    }

    public func removeOptions(keys: [Coder::Coder.Text<Bluesky.ATProtocol.NSID>], scope: BlueskyContracts3.Tools.Ozone.Setting.Request.RemoveOptions.Scope) async throws(Bluesky.Failure) -> JSON {
        try await self.contract.tools.ozone.setting.removeOptions(BlueskyContracts3.Tools.Ozone.Setting.Request.RemoveOptions(keys: keys, scope: scope))
    }

    public func upsertOption(
        key: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
        scope: BlueskyContracts3.Tools.Ozone.Setting.Request.UpsertOption.Scope,
        value: JSON,
        description: String? = nil,
        managerRole: BlueskyContracts3.Tools.Ozone.Setting.Request.UpsertOption.ManagerRole? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Setting.Reply.UpsertOption {
        try await self.contract.tools.ozone.setting.upsertOption(
            BlueskyContracts3.Tools.Ozone.Setting.Request.UpsertOption(key: key, scope: scope, value: value, description: description, managerRole: managerRole)
        )
    }
}
