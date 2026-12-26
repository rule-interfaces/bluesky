public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BlueskyContracts2.Chat {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bsky: Bsky.Interface, Sendable {
        public protocol Interface {
            var actor: BlueskyContracts2.Chat.Bsky.Actor { get }
            var convo: BlueskyContracts2.Chat.Bsky.Convo { get }
            var group: BlueskyContracts2.Chat.Bsky.Group { get }
            var moderation: BlueskyContracts2.Chat.Bsky.Moderation { get }
            var notification: BlueskyContracts2.Chat.Bsky.Notification { get }
        }
    }
}

extension BlueskyContracts2.Chat.Bsky: HTTP.Interface {}
