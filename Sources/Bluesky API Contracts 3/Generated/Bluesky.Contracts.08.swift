public import Bluesky
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension BlueskyContracts3.Tools.Ozone {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Server: Server.Interface, Sendable {
        public protocol Interface {
            func getCapabilities() async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Server.Reply.GetCapabilities
            func getConfig() async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Server.Reply.GetConfig
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Server: HTTP.Interface {}

extension BlueskyContracts3.Tools.Ozone.Server.GetCapabilities: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.server.getCapabilities"
    }
}

extension BlueskyContracts3.Tools.Ozone.Server.GetConfig: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.server.getConfig"
    }
}

extension BlueskyContracts3.Tools.Ozone.Server {
    public enum Reply {}
}

extension BlueskyContracts3.Tools.Ozone.Server.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCapabilities: Hashable, Sendable, JSON.Coded {
        public var notifications: Bluesky.ToolsOzoneServerGetCapabilitiesNotificationConfig?

        public init(notifications: Bluesky.ToolsOzoneServerGetCapabilitiesNotificationConfig? = nil) {
            self.notifications = notifications
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Server.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConfig: Hashable, Sendable, JSON.Coded {
        public var appview: Bluesky.ToolsOzoneServerGetConfigServiceConfig?
        public var pds: Bluesky.ToolsOzoneServerGetConfigServiceConfig?
        @Named("blobDivert")
        public var blobDivert: Bluesky.ToolsOzoneServerGetConfigServiceConfig?
        public var chat: Bluesky.ToolsOzoneServerGetConfigServiceConfig?
        public var viewer: Bluesky.ToolsOzoneServerGetConfigViewerConfig?
        @Named("verifierDid")
        public var verifierDid: Coder::Coder.Text<W3C.DID>?

        public init(
            appview: Bluesky.ToolsOzoneServerGetConfigServiceConfig? = nil,
            pds: Bluesky.ToolsOzoneServerGetConfigServiceConfig? = nil,
            blobDivert: Bluesky.ToolsOzoneServerGetConfigServiceConfig? = nil,
            chat: Bluesky.ToolsOzoneServerGetConfigServiceConfig? = nil,
            viewer: Bluesky.ToolsOzoneServerGetConfigViewerConfig? = nil,
            verifierDid: Coder::Coder.Text<W3C.DID>? = nil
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
