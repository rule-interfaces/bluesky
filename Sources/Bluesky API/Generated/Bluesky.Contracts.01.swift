public import Bluesky_API_Contracts_1
public import Bluesky_API_Contracts_2
public import Bluesky_API_Contracts_3
public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BlueskyContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var app: BlueskyContracts1.App { get }
            var chat: BlueskyContracts2.Chat { get }
            var com: BlueskyContracts2.Com { get }
            var tools: BlueskyContracts3.Tools { get }
        }
    }
}

extension BlueskyContracts.API: HTTP.Interface {}

extension BlueskyContracts.API {
    public typealias App = BlueskyContracts1.App
}

extension BlueskyContracts.API {
    public typealias Chat = BlueskyContracts2.Chat
}

extension BlueskyContracts.API {
    public typealias Com = BlueskyContracts2.Com
}

extension BlueskyContracts.API {
    public typealias Tools = BlueskyContracts3.Tools
}
