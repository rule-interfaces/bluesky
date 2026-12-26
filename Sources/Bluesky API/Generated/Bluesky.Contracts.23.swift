public import Bluesky
public import Bluesky_API_Contracts_2
public import Bluesky_Types
public import Bluesky_Types_1

extension Bluesky.Path.Chat.Bsky {
    public struct Notification: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Chat.Bsky {
    public var notification: Bluesky.Path.Chat.Bsky.Notification { .init(contract: contract) }
}

extension Bluesky.Path.Chat.Bsky.Notification {
    public func getPreferences() async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Notification.Reply.GetPreferences { try await self.contract.chat.bsky.notification.getPreferences() }

    public func putPreferences(
        chat: Bluesky.ChatBskyNotificationDefsChatPreference? = nil,
        chatRequest: Bluesky.ChatBskyNotificationDefsChatPreference? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Chat.Bsky.Notification.Reply.PutPreferences {
        try await self.contract.chat.bsky.notification.putPreferences(BlueskyContracts2.Chat.Bsky.Notification.Request.PutPreferences(chat: chat, chatRequest: chatRequest))
    }
}
