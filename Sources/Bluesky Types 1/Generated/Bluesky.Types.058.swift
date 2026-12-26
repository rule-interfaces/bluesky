public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatBskyNotificationDefsPreferences: Hashable, Sendable, JSON.Coded {
        public var chat: Bluesky.ChatBskyNotificationDefsChatPreference
        @Named("chatRequest")
        public var chatRequest: Bluesky.ChatBskyNotificationDefsChatPreference

        public init(chat: Bluesky.ChatBskyNotificationDefsChatPreference, chatRequest: Bluesky.ChatBskyNotificationDefsChatPreference) {
            self.chat = chat
            self.chatRequest = chatRequest
        }
    }
}
