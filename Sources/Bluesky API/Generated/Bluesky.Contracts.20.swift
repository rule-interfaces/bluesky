public import Bluesky
public import Bluesky_API_Contracts_2
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
public import W3C_DID

extension Bluesky.Path.Chat.Bsky {
    public struct Convo: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Chat.Bsky {
    public var convo: Bluesky.Path.Chat.Bsky.Convo { .init(contract: contract) }
}

extension Bluesky.Path.Chat.Bsky.Convo {
    public func acceptConvo(convoId: String) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.AcceptConvo {
        try await self.contract.chat.bsky.convo.acceptConvo(BlueskyContracts2.Chat.Bsky.Convo.Request.AcceptConvo(convoId: convoId))
    }

    public func addReaction(convoId: String, messageId: String, value: String) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.AddReaction {
        try await self.contract.chat.bsky.convo.addReaction(BlueskyContracts2.Chat.Bsky.Convo.Request.AddReaction(convoId: convoId, messageId: messageId, value: value))
    }

    public func deleteMessageForSelf(convoId: String, messageId: String) async throws(Bluesky.Failure) -> Bluesky.ChatBskyConvoDefsDeletedMessageView {
        try await self.contract.chat.bsky.convo.deleteMessageForSelf(BlueskyContracts2.Chat.Bsky.Convo.Request.DeleteMessageForSelf(convoId: convoId, messageId: messageId))
    }

    public func getConvo(convoId: String) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.GetConvo {
        try await self.contract.chat.bsky.convo.getConvo(BlueskyContracts2.Chat.Bsky.Convo.Request.GetConvoQuery(convoId: convoId))
    }

    public func getConvoAvailability(members: [Coder::Coder.Text<W3C.DID>]) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.GetConvoAvailability {
        try await self.contract.chat.bsky.convo.getConvoAvailability(BlueskyContracts2.Chat.Bsky.Convo.Request.GetConvoAvailabilityQuery(members: members))
    }

    public func getConvoForMembers(members: [Coder::Coder.Text<W3C.DID>]) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.GetConvoForMembers {
        try await self.contract.chat.bsky.convo.getConvoForMembers(BlueskyContracts2.Chat.Bsky.Convo.Request.GetConvoForMembersQuery(members: members))
    }

    public func getConvoMembers(convoId: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.GetConvoMembers {
        try await self.contract.chat.bsky.convo.getConvoMembers(BlueskyContracts2.Chat.Bsky.Convo.Request.GetConvoMembersQuery(convoId: convoId, limit: limit, cursor: cursor))
    }

    public func getLog(cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.GetLog {
        try await self.contract.chat.bsky.convo.getLog(BlueskyContracts2.Chat.Bsky.Convo.Request.GetLogQuery(cursor: cursor))
    }

    public func getMessages(convoId: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.GetMessages {
        try await self.contract.chat.bsky.convo.getMessages(BlueskyContracts2.Chat.Bsky.Convo.Request.GetMessagesQuery(convoId: convoId, limit: limit, cursor: cursor))
    }

    public func getUnreadCounts(includeGroupChats: Bool? = nil) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.GetUnreadCounts {
        try await self.contract.chat.bsky.convo.getUnreadCounts(BlueskyContracts2.Chat.Bsky.Convo.Request.GetUnreadCountsQuery(includeGroupChats: includeGroupChats))
    }

    public func leaveConvo(convoId: String) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.LeaveConvo {
        try await self.contract.chat.bsky.convo.leaveConvo(BlueskyContracts2.Chat.Bsky.Convo.Request.LeaveConvo(convoId: convoId))
    }

    public func listConvoRequests(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.ListConvoRequests {
        try await self.contract.chat.bsky.convo.listConvoRequests(BlueskyContracts2.Chat.Bsky.Convo.Request.ListConvoRequestsQuery(limit: limit, cursor: cursor))
    }

    public func listConvos(
        limit: Int64? = nil,
        cursor: String? = nil,
        readState: String? = nil,
        status: String? = nil,
        kind: String? = nil,
        lockStatus: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.ListConvos {
        try await self.contract.chat.bsky.convo.listConvos(
            BlueskyContracts2.Chat.Bsky.Convo.Request.ListConvosQuery(limit: limit, cursor: cursor, readState: readState, status: status, kind: kind, lockStatus: lockStatus)
        )
    }

    public func lockConvo(convoId: String) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.LockConvo {
        try await self.contract.chat.bsky.convo.lockConvo(BlueskyContracts2.Chat.Bsky.Convo.Request.LockConvo(convoId: convoId))
    }

    public func muteConvo(convoId: String) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.MuteConvo {
        try await self.contract.chat.bsky.convo.muteConvo(BlueskyContracts2.Chat.Bsky.Convo.Request.MuteConvo(convoId: convoId))
    }

    public func removeReaction(convoId: String, messageId: String, value: String) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.RemoveReaction {
        try await self.contract.chat.bsky.convo.removeReaction(BlueskyContracts2.Chat.Bsky.Convo.Request.RemoveReaction(convoId: convoId, messageId: messageId, value: value))
    }

    public func sendMessage(convoId: String, message: Bluesky.ChatBskyConvoDefsMessageInput) async throws(Bluesky.Failure) -> Bluesky.ChatBskyConvoDefsMessageView {
        try await self.contract.chat.bsky.convo.sendMessage(BlueskyContracts2.Chat.Bsky.Convo.Request.SendMessage(convoId: convoId, message: message))
    }

    public func sendMessageBatch(items: [Bluesky.ChatBskyConvoSendMessageBatchBatchItem]) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.SendMessageBatch {
        try await self.contract.chat.bsky.convo.sendMessageBatch(BlueskyContracts2.Chat.Bsky.Convo.Request.SendMessageBatch(items: items))
    }

    public func unlockConvo(convoId: String) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.UnlockConvo {
        try await self.contract.chat.bsky.convo.unlockConvo(BlueskyContracts2.Chat.Bsky.Convo.Request.UnlockConvo(convoId: convoId))
    }

    public func unmuteConvo(convoId: String) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.UnmuteConvo {
        try await self.contract.chat.bsky.convo.unmuteConvo(BlueskyContracts2.Chat.Bsky.Convo.Request.UnmuteConvo(convoId: convoId))
    }

    public func updateAllRead(status: BlueskyContracts2.Chat.Bsky.Convo.Request.UpdateAllRead.Status? = nil) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.UpdateAllRead {
        try await self.contract.chat.bsky.convo.updateAllRead(BlueskyContracts2.Chat.Bsky.Convo.Request.UpdateAllRead(status: status))
    }

    public func updateRead(convoId: String, messageId: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Convo.Reply.UpdateRead {
        try await self.contract.chat.bsky.convo.updateRead(BlueskyContracts2.Chat.Bsky.Convo.Request.UpdateRead(convoId: convoId, messageId: messageId))
    }
}
