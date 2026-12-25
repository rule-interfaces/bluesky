import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Bluesky.API.Chat.Bsky {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Notification: Notification.Interface, Sendable {
        public protocol Interface {
            func getPreferences() async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Notification.Reply.GetPreferences
            func putPreferences(_ request: Bluesky.API.Chat.Bsky.Notification.Request.PutPreferences) async throws(Bluesky.Failure) -> Bluesky.API.Chat.Bsky.Notification.Reply.PutPreferences
        }
    }
}

extension Bluesky.API.Chat.Bsky.Notification: HTTP.Interface {}

extension Bluesky.API.Chat.Bsky.Notification.GetPreferences: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/chat.bsky.notification.getPreferences"
    }
}

extension Bluesky.API.Chat.Bsky.Notification.PutPreferences: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/chat.bsky.notification.putPreferences"
        HTTP.Body.json(Bluesky.API.Chat.Bsky.Notification.Request.PutPreferences.self)
    }
}

extension Bluesky.API.Chat.Bsky.Notification {
    public enum Request {}
}

extension Bluesky.API.Chat.Bsky.Notification.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutPreferences: Hashable, Sendable, JSON.Coded {
        public var chat: Bluesky.ChatBskyNotificationDefsChatPreference?
        @Named("chatRequest")
        public var chatRequest: Bluesky.ChatBskyNotificationDefsChatPreference?

        public init(chat: Bluesky.ChatBskyNotificationDefsChatPreference? = nil, chatRequest: Bluesky.ChatBskyNotificationDefsChatPreference? = nil) {
            self.chat = chat
            self.chatRequest = chatRequest
        }
    }
}

extension Bluesky.API.Chat.Bsky.Notification {
    public enum Reply {}
}

extension Bluesky.API.Chat.Bsky.Notification.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPreferences: Hashable, Sendable, JSON.Coded {
        public var preferences: Bluesky.ChatBskyNotificationDefsPreferences

        public init(preferences: Bluesky.ChatBskyNotificationDefsPreferences) {
            self.preferences = preferences
        }
    }
}

extension Bluesky.API.Chat.Bsky.Notification.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutPreferences: Hashable, Sendable, JSON.Coded {
        public var preferences: Bluesky.ChatBskyNotificationDefsPreferences

        public init(preferences: Bluesky.ChatBskyNotificationDefsPreferences) {
            self.preferences = preferences
        }
    }
}
