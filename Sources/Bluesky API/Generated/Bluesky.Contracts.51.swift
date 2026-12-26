public import Bluesky
public import Bluesky_API_Contracts_3
public import Bluesky_Types
public import Coder
public import W3C_DID

extension Bluesky.Path.Tools.Ozone {
    public struct Team: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Tools.Ozone {
    public var team: Bluesky.Path.Tools.Ozone.Team { .init(contract: contract) }
}

extension Bluesky.Path.Tools.Ozone.Team {
    public func addMember(did: Coder::Coder.Text<W3C.DID>, role: BlueskyContracts3.Tools.Ozone.Team.Request.AddMember.Role) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneTeamDefsMember {
        try await self.contract.tools.ozone.team.addMember(BlueskyContracts3.Tools.Ozone.Team.Request.AddMember(did: did, role: role))
    }

    public func deleteMember(did: Coder::Coder.Text<W3C.DID>) async throws(Bluesky.Failure) {
        try await self.contract.tools.ozone.team.deleteMember(BlueskyContracts3.Tools.Ozone.Team.Request.DeleteMember(did: did))
    }

    public func listMembers(
        q: String? = nil,
        disabled: Bool? = nil,
        roles: [String]? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Team.Reply.ListMembers {
        try await self.contract.tools.ozone.team.listMembers(BlueskyContracts3.Tools.Ozone.Team.Request.ListMembersQuery(q: q, disabled: disabled, roles: roles, limit: limit, cursor: cursor))
    }

    public func listOnlineMembers(limit: Int64? = nil) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Team.Reply.ListOnlineMembers {
        try await self.contract.tools.ozone.team.listOnlineMembers(BlueskyContracts3.Tools.Ozone.Team.Request.ListOnlineMembersQuery(limit: limit))
    }

    public func updateMember(
        did: Coder::Coder.Text<W3C.DID>,
        disabled: Bool? = nil,
        role: BlueskyContracts3.Tools.Ozone.Team.Request.UpdateMember.Role? = nil
    ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneTeamDefsMember {
        try await self.contract.tools.ozone.team.updateMember(BlueskyContracts3.Tools.Ozone.Team.Request.UpdateMember(did: did, disabled: disabled, role: role))
    }
}
