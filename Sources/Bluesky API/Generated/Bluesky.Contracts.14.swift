public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Bluesky.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct App: App.Interface, Sendable {
        public protocol Interface {
            var bsky: Bluesky.API.App.Bsky { get }
        }
    }
}

extension Bluesky.API.App: HTTP.Interface {}
