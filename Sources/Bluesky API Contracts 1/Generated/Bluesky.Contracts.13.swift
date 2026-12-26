public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BlueskyContracts1.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bsky: Bsky.Interface, Sendable {
        public protocol Interface {
            var actor: BlueskyContracts1.App.Bsky.Actor { get }
            var ageassurance: BlueskyContracts1.App.Bsky.Ageassurance { get }
            var bookmark: BlueskyContracts1.App.Bsky.Bookmark { get }
            var contact: BlueskyContracts1.App.Bsky.Contact { get }
            var draft: BlueskyContracts1.App.Bsky.Draft { get }
            var embedValue: BlueskyContracts1.App.Bsky.EmbedValue { get }
            var feed: BlueskyContracts1.App.Bsky.Feed { get }
            var graph: BlueskyContracts1.App.Bsky.Graph { get }
            var labeler: BlueskyContracts1.App.Bsky.Labeler { get }
            var notification: BlueskyContracts1.App.Bsky.Notification { get }
            var unspecced: BlueskyContracts1.App.Bsky.Unspecced { get }
            var video: BlueskyContracts1.App.Bsky.Video { get }
        }
    }
}

extension BlueskyContracts1.App.Bsky: HTTP.Interface {}
