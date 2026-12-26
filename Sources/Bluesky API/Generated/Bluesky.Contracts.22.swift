public import Bluesky
public import Bluesky_API_Contracts_2
public import Bluesky_Types
public import Coder
public import W3C_DID

extension Bluesky.Path.Chat.Bsky {
    public struct Moderation: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Chat.Bsky {
    public var moderation: Bluesky.Path.Chat.Bsky.Moderation { .init(contract: contract) }
}

extension Bluesky.Path.Chat.Bsky.Moderation {
    public func getActorMetadata(actor: Coder::Coder.Text<W3C.DID>) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Moderation.Reply.GetActorMetadata {
        try await self.contract.chat.bsky.moderation.getActorMetadata(BlueskyContracts2.Chat.Bsky.Moderation.Request.GetActorMetadataQuery(actor: actor))
    }

    public func getConvo(convoId: String) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Moderation.Reply.GetConvo {
        try await self.contract.chat.bsky.moderation.getConvo(BlueskyContracts2.Chat.Bsky.Moderation.Request.GetConvoQuery(convoId: convoId))
    }

    public func getConvoMembers(convoId: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Moderation.Reply.GetConvoMembers {
        try await self.contract.chat.bsky.moderation.getConvoMembers(BlueskyContracts2.Chat.Bsky.Moderation.Request.GetConvoMembersQuery(convoId: convoId, limit: limit, cursor: cursor))
    }

    public func getConvos(convoIds: [String]) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Moderation.Reply.GetConvos {
        try await self.contract.chat.bsky.moderation.getConvos(BlueskyContracts2.Chat.Bsky.Moderation.Request.GetConvosQuery(convoIds: convoIds))
    }

    public func getMessageContext(
        messageId: String,
        convoId: String? = nil,
        before: Int64? = nil,
        after: Int64? = nil,
        maxInterleavedSystemMessages: Int64? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Moderation.Reply.GetMessageContext {
        try await self.contract.chat.bsky.moderation.getMessageContext(
            BlueskyContracts2.Chat.Bsky.Moderation.Request.GetMessageContextQuery(
                messageId: messageId,
                convoId: convoId,
                before: before,
                after: after,
                maxInterleavedSystemMessages: maxInterleavedSystemMessages
            )
        )
    }

    public func updateActorAccess(actor: Coder::Coder.Text<W3C.DID>, allowAccess: Bool, ref: String? = nil) async throws(Bluesky.Failure) {
        try await self.contract.chat.bsky.moderation.updateActorAccess(BlueskyContracts2.Chat.Bsky.Moderation.Request.UpdateActorAccess(actor: actor, allowAccess: allowAccess, ref: ref))
    }
}
