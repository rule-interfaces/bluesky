public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Bluesky {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var app: Bluesky.API.App { get }
            var chat: Bluesky.API.Chat { get }
            var com: Bluesky.API.Com { get }
            var tools: Bluesky.API.Tools { get }
        }
    }
}

extension Bluesky.API: HTTP.Interface {}
