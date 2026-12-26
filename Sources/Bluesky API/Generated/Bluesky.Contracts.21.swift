public import Bluesky
public import Bluesky_API_Contracts_2
public import Bluesky_Types
public import Coder
public import JSON
public import W3C_DID

extension Bluesky.Path.Chat.Bsky {
    public struct Group: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Chat.Bsky {
    public var group: Bluesky.Path.Chat.Bsky.Group { .init(contract: contract) }
}

extension Bluesky.Path.Chat.Bsky.Group {
    public func addMembers(convoId: String, members: [Coder::Coder.Text<W3C.DID>]) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.AddMembers {
        try await self.contract.chat.bsky.group.addMembers(BlueskyContracts2.Chat.Bsky.Group.Request.AddMembers(convoId: convoId, members: members))
    }

    public func approveJoinRequest(convoId: String, member: Coder::Coder.Text<W3C.DID>) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.ApproveJoinRequest {
        try await self.contract.chat.bsky.group.approveJoinRequest(BlueskyContracts2.Chat.Bsky.Group.Request.ApproveJoinRequest(convoId: convoId, member: member))
    }

    public func createGroup(members: [Coder::Coder.Text<W3C.DID>], name: String) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.CreateGroup {
        try await self.contract.chat.bsky.group.createGroup(BlueskyContracts2.Chat.Bsky.Group.Request.CreateGroup(members: members, name: name))
    }

    public func createJoinLink(
        convoId: String,
        joinRule: BlueskyContracts2.Chat.Bsky.Group.Request.CreateJoinLink.JoinRule,
        requireApproval: Bool? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.CreateJoinLink {
        try await self.contract.chat.bsky.group.createJoinLink(BlueskyContracts2.Chat.Bsky.Group.Request.CreateJoinLink(convoId: convoId, joinRule: joinRule, requireApproval: requireApproval))
    }

    public func disableJoinLink(convoId: String) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.DisableJoinLink {
        try await self.contract.chat.bsky.group.disableJoinLink(BlueskyContracts2.Chat.Bsky.Group.Request.DisableJoinLink(convoId: convoId))
    }

    public func editGroup(convoId: String, name: String) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.EditGroup {
        try await self.contract.chat.bsky.group.editGroup(BlueskyContracts2.Chat.Bsky.Group.Request.EditGroup(convoId: convoId, name: name))
    }

    public func editJoinLink(
        convoId: String,
        requireApproval: Bool? = nil,
        joinRule: BlueskyContracts2.Chat.Bsky.Group.Request.EditJoinLink.JoinRule? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.EditJoinLink {
        try await self.contract.chat.bsky.group.editJoinLink(BlueskyContracts2.Chat.Bsky.Group.Request.EditJoinLink(convoId: convoId, requireApproval: requireApproval, joinRule: joinRule))
    }

    public func enableJoinLink(convoId: String) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.EnableJoinLink {
        try await self.contract.chat.bsky.group.enableJoinLink(BlueskyContracts2.Chat.Bsky.Group.Request.EnableJoinLink(convoId: convoId))
    }

    public func getJoinLinkPreviews(codes: [String]) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.GetJoinLinkPreviews {
        try await self.contract.chat.bsky.group.getJoinLinkPreviews(BlueskyContracts2.Chat.Bsky.Group.Request.GetJoinLinkPreviewsQuery(codes: codes))
    }

    public func listJoinRequests(convoId: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.ListJoinRequests {
        try await self.contract.chat.bsky.group.listJoinRequests(BlueskyContracts2.Chat.Bsky.Group.Request.ListJoinRequestsQuery(convoId: convoId, limit: limit, cursor: cursor))
    }

    public func listMutualGroups(
        subject: Coder::Coder.Text<W3C.DID>,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.ListMutualGroups {
        try await self.contract.chat.bsky.group.listMutualGroups(BlueskyContracts2.Chat.Bsky.Group.Request.ListMutualGroupsQuery(subject: subject, limit: limit, cursor: cursor))
    }

    public func rejectJoinRequest(convoId: String, member: Coder::Coder.Text<W3C.DID>) async throws(Bluesky.Failure) -> JSON {
        try await self.contract.chat.bsky.group.rejectJoinRequest(BlueskyContracts2.Chat.Bsky.Group.Request.RejectJoinRequest(convoId: convoId, member: member))
    }

    public func removeMembers(convoId: String, members: [Coder::Coder.Text<W3C.DID>]) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.RemoveMembers {
        try await self.contract.chat.bsky.group.removeMembers(BlueskyContracts2.Chat.Bsky.Group.Request.RemoveMembers(convoId: convoId, members: members))
    }

    public func requestJoin(code: String) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Group.Reply.RequestJoin {
        try await self.contract.chat.bsky.group.requestJoin(BlueskyContracts2.Chat.Bsky.Group.Request.RequestJoin(code: code))
    }

    public func updateJoinRequestsRead(convoId: String) async throws(Bluesky.Failure) -> JSON {
        try await self.contract.chat.bsky.group.updateJoinRequestsRead(BlueskyContracts2.Chat.Bsky.Group.Request.UpdateJoinRequestsRead(convoId: convoId))
    }

    public func withdrawJoinRequest(convoId: String) async throws(Bluesky.Failure) -> JSON {
        try await self.contract.chat.bsky.group.withdrawJoinRequest(BlueskyContracts2.Chat.Bsky.Group.Request.WithdrawJoinRequest(convoId: convoId))
    }
}
