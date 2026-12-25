public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Bluesky.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Com: Com.Interface, Sendable {
        public protocol Interface {
            var atproto: Bluesky.API.Com.Atproto { get }
        }
    }
}

extension Bluesky.API.Com: HTTP.Interface {}
