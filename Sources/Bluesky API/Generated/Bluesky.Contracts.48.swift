public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Bluesky.API.Tools {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ozone: Ozone.Interface, Sendable {
        public protocol Interface {
            var communication: Bluesky.API.Tools.Ozone.Communication { get }
            var hosting: Bluesky.API.Tools.Ozone.Hosting { get }
            var inbox: Bluesky.API.Tools.Ozone.Inbox { get }
            var moderation: Bluesky.API.Tools.Ozone.Moderation { get }
            var queue: Bluesky.API.Tools.Ozone.Queue { get }
            var report: Bluesky.API.Tools.Ozone.Report { get }
            var safelink: Bluesky.API.Tools.Ozone.Safelink { get }
            var server: Bluesky.API.Tools.Ozone.Server { get }
            var set: Bluesky.API.Tools.Ozone.Set { get }
            var setting: Bluesky.API.Tools.Ozone.Setting { get }
            var signature: Bluesky.API.Tools.Ozone.Signature { get }
            var team: Bluesky.API.Tools.Ozone.Team { get }
            var verification: Bluesky.API.Tools.Ozone.Verification { get }
        }
    }
}

extension Bluesky.API.Tools.Ozone: HTTP.Interface {}
