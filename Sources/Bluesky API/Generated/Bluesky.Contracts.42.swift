import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Bluesky.API.Tools.Ozone {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Server: Server.Interface, Sendable {
        public protocol Interface {
            func getCapabilities() async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Server.Reply.GetCapabilities
            func getConfig() async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Server.Reply.GetConfig
        }
    }
}

extension Bluesky.API.Tools.Ozone.Server: HTTP.Interface {}

extension Bluesky.API.Tools.Ozone.Server.GetCapabilities: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.server.getCapabilities"
    }
}

extension Bluesky.API.Tools.Ozone.Server.GetConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.server.getConfig"
    }
}

extension Bluesky.API.Tools.Ozone.Server {
    public enum Reply {}
}

extension Bluesky.API.Tools.Ozone.Server.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCapabilities: Hashable, Sendable, JSON.Coded {
        public var notifications: Bluesky.ToolsOzoneServerGetCapabilitiesNotificationConfig?

        public init(notifications: Bluesky.ToolsOzoneServerGetCapabilitiesNotificationConfig? = nil) {
            self.notifications = notifications
        }
    }
}

extension Bluesky.API.Tools.Ozone.Server.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConfig: Hashable, Sendable, JSON.Coded {
        public var appview: Bluesky.ToolsOzoneServerGetConfigServiceConfig?
        public var pds: Bluesky.ToolsOzoneServerGetConfigServiceConfig?
        @Named("blobDivert")
        public var blobDivert: Bluesky.ToolsOzoneServerGetConfigServiceConfig?
        public var chat: Bluesky.ToolsOzoneServerGetConfigServiceConfig?
        public var viewer: Bluesky.ToolsOzoneServerGetConfigViewerConfig?
        @Named("verifierDid")
        public var verifierDid: String?

        public init(
            appview: Bluesky.ToolsOzoneServerGetConfigServiceConfig? = nil,
            pds: Bluesky.ToolsOzoneServerGetConfigServiceConfig? = nil,
            blobDivert: Bluesky.ToolsOzoneServerGetConfigServiceConfig? = nil,
            chat: Bluesky.ToolsOzoneServerGetConfigServiceConfig? = nil,
            viewer: Bluesky.ToolsOzoneServerGetConfigViewerConfig? = nil,
            verifierDid: String? = nil
        ) {
            self.appview = appview
            self.pds = pds
            self.blobDivert = blobDivert
            self.chat = chat
            self.viewer = viewer
            self.verifierDid = verifierDid
        }
    }
}
