public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BlueskyContracts2.Com {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Atproto: Atproto.Interface, Sendable {
        public protocol Interface {
            var admin: BlueskyContracts2.Com.Atproto.Admin { get }
            var identity: BlueskyContracts2.Com.Atproto.Identity { get }
            var label: BlueskyContracts2.Com.Atproto.Label { get }
            var lexicon: BlueskyContracts2.Com.Atproto.Lexicon { get }
            var managedspace: BlueskyContracts2.Com.Atproto.Managedspace { get }
            var memberspace: BlueskyContracts2.Com.Atproto.Memberspace { get }
            var moderation: BlueskyContracts2.Com.Atproto.Moderation { get }
            var repo: BlueskyContracts2.Com.Atproto.Repo { get }
            var server: BlueskyContracts2.Com.Atproto.Server { get }
            var space: BlueskyContracts2.Com.Atproto.Space { get }
            var sync: BlueskyContracts2.Com.Atproto.Sync { get }
            var temp: BlueskyContracts2.Com.Atproto.Temp { get }
        }
    }
}

extension BlueskyContracts2.Com.Atproto: HTTP.Interface {}
