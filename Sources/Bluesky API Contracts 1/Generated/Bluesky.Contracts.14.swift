public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BlueskyContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct App: App.Interface, Sendable {
        public protocol Interface {
            var bsky: BlueskyContracts1.App.Bsky { get }
        }
    }
}

extension BlueskyContracts1.App: HTTP.Interface {}
