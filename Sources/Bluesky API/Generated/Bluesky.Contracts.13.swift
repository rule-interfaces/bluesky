public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Bluesky.API.App {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bsky: Bsky.Interface, Sendable {
        public protocol Interface {
            var actor: Bluesky.API.App.Bsky.Actor { get }
            var ageassurance: Bluesky.API.App.Bsky.Ageassurance { get }
            var bookmark: Bluesky.API.App.Bsky.Bookmark { get }
            var contact: Bluesky.API.App.Bsky.Contact { get }
            var draft: Bluesky.API.App.Bsky.Draft { get }
            var embedValue: Bluesky.API.App.Bsky.EmbedValue { get }
            var feed: Bluesky.API.App.Bsky.Feed { get }
            var graph: Bluesky.API.App.Bsky.Graph { get }
            var labeler: Bluesky.API.App.Bsky.Labeler { get }
            var notification: Bluesky.API.App.Bsky.Notification { get }
            var unspecced: Bluesky.API.App.Bsky.Unspecced { get }
            var video: Bluesky.API.App.Bsky.Video { get }
        }
    }
}

extension Bluesky.API.App.Bsky: HTTP.Interface {}
