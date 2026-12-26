public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BlueskyContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Com: Com.Interface, Sendable {
        public protocol Interface {
            var atproto: BlueskyContracts2.Com.Atproto { get }
        }
    }
}

extension BlueskyContracts2.Com: HTTP.Interface {}
