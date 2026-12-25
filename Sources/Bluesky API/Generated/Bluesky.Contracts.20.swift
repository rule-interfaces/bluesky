public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Bluesky.API.Chat {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bsky: Bsky.Interface, Sendable {
        public protocol Interface {
            var actor: Bluesky.API.Chat.Bsky.Actor { get }
            var convo: Bluesky.API.Chat.Bsky.Convo { get }
            var group: Bluesky.API.Chat.Bsky.Group { get }
            var moderation: Bluesky.API.Chat.Bsky.Moderation { get }
            var notification: Bluesky.API.Chat.Bsky.Notification { get }
        }
    }
}

extension Bluesky.API.Chat.Bsky: HTTP.Interface {}

extension Bluesky.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var bsky: Bluesky.API.Chat.Bsky { get }
        }
    }
}

extension Bluesky.API.Chat: HTTP.Interface {}
