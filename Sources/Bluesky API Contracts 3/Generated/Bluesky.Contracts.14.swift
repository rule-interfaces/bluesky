public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BlueskyContracts3.Tools {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ozone: Ozone.Interface, Sendable {
        public protocol Interface {
            var communication: BlueskyContracts3.Tools.Ozone.Communication { get }
            var hosting: BlueskyContracts3.Tools.Ozone.Hosting { get }
            var inbox: BlueskyContracts3.Tools.Ozone.Inbox { get }
            var moderation: BlueskyContracts3.Tools.Ozone.Moderation { get }
            var queue: BlueskyContracts3.Tools.Ozone.Queue { get }
            var report: BlueskyContracts3.Tools.Ozone.Report { get }
            var safelink: BlueskyContracts3.Tools.Ozone.Safelink { get }
            var server: BlueskyContracts3.Tools.Ozone.Server { get }
            var set: BlueskyContracts3.Tools.Ozone.Set { get }
            var setting: BlueskyContracts3.Tools.Ozone.Setting { get }
            var signature: BlueskyContracts3.Tools.Ozone.Signature { get }
            var team: BlueskyContracts3.Tools.Ozone.Team { get }
            var verification: BlueskyContracts3.Tools.Ozone.Verification { get }
        }
    }
}

extension BlueskyContracts3.Tools.Ozone: HTTP.Interface {}
