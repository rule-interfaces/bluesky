public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BlueskyContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var bsky: BlueskyContracts2.Chat.Bsky { get }
        }
    }
}

extension BlueskyContracts2.Chat: HTTP.Interface {}
