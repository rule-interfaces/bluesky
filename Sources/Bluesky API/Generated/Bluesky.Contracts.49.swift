public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Bluesky.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tools: Tools.Interface, Sendable {
        public protocol Interface {
            var ozone: Bluesky.API.Tools.Ozone { get }
        }
    }
}

extension Bluesky.API.Tools: HTTP.Interface {}
