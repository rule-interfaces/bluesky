public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Bluesky.API.Com {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Atproto: Atproto.Interface, Sendable {
        public protocol Interface {
            var admin: Bluesky.API.Com.Atproto.Admin { get }
            var identity: Bluesky.API.Com.Atproto.Identity { get }
            var label: Bluesky.API.Com.Atproto.Label { get }
            var lexicon: Bluesky.API.Com.Atproto.Lexicon { get }
            var managedspace: Bluesky.API.Com.Atproto.Managedspace { get }
            var memberspace: Bluesky.API.Com.Atproto.Memberspace { get }
            var moderation: Bluesky.API.Com.Atproto.Moderation { get }
            var repo: Bluesky.API.Com.Atproto.Repo { get }
            var server: Bluesky.API.Com.Atproto.Server { get }
            var space: Bluesky.API.Com.Atproto.Space { get }
            var sync: Bluesky.API.Com.Atproto.Sync { get }
            var temp: Bluesky.API.Com.Atproto.Temp { get }
        }
    }
}

extension Bluesky.API.Com.Atproto: HTTP.Interface {}
