public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BlueskyContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tools: Tools.Interface, Sendable {
        public protocol Interface {
            var ozone: BlueskyContracts3.Tools.Ozone { get }
        }
    }
}

extension BlueskyContracts3.Tools: HTTP.Interface {}
