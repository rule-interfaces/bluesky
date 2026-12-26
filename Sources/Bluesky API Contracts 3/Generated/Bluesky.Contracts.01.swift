public import Bluesky
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_5646
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_5646
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension BlueskyContracts3.Tools.Ozone {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Communication: Communication.Interface, Sendable {
        public protocol Interface {
            func createTemplate(_ request: BlueskyContracts3.Tools.Ozone.Communication.Request.CreateTemplate) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneCommunicationDefsTemplateView
            func deleteTemplate(_ request: BlueskyContracts3.Tools.Ozone.Communication.Request.DeleteTemplate) async throws(Bluesky.Failure)
            func listTemplates() async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Communication.Reply.ListTemplates
            func updateTemplate(_ request: BlueskyContracts3.Tools.Ozone.Communication.Request.UpdateTemplate) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneCommunicationDefsTemplateView
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Communication: HTTP.Interface {}

extension BlueskyContracts3.Tools.Ozone.Communication.CreateTemplate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.communication.createTemplate"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Communication.Request.CreateTemplate.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Communication.DeleteTemplate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.communication.deleteTemplate"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Communication.Request.DeleteTemplate.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Communication.ListTemplates: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.communication.listTemplates"
    }
}

extension BlueskyContracts3.Tools.Ozone.Communication.UpdateTemplate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.communication.updateTemplate"
        HTTP.Body.json(BlueskyContracts3.Tools.Ozone.Communication.Request.UpdateTemplate.self)
    }
}

extension BlueskyContracts3.Tools.Ozone.Communication {
    public enum Request {}
}

extension BlueskyContracts3.Tools.Ozone.Communication.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTemplate: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("contentMarkdown")
        public var contentMarkdown: String
        public var subject: String
        public var lang: Coder::Coder.Text<IETF.RFC.`5646`.Tag>?
        @Named("createdBy")
        public var createdBy: Coder::Coder.Text<W3C.DID>?

        public init(name: String, contentMarkdown: String, subject: String, lang: Coder::Coder.Text<IETF.RFC.`5646`.Tag>? = nil, createdBy: Coder::Coder.Text<W3C.DID>? = nil) {
            self.name = name
            self.contentMarkdown = contentMarkdown
            self.subject = subject
            self.lang = lang
            self.createdBy = createdBy
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Communication.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteTemplate: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Communication.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateTemplate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String?
        public var lang: Coder::Coder.Text<IETF.RFC.`5646`.Tag>?
        @Named("contentMarkdown")
        public var contentMarkdown: String?
        public var subject: String?
        @Named("updatedBy")
        public var updatedBy: Coder::Coder.Text<W3C.DID>?
        public var disabled: Bool?

        public init(
            id: String,
            name: String? = nil,
            lang: Coder::Coder.Text<IETF.RFC.`5646`.Tag>? = nil,
            contentMarkdown: String? = nil,
            subject: String? = nil,
            updatedBy: Coder::Coder.Text<W3C.DID>? = nil,
            disabled: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.lang = lang
            self.contentMarkdown = contentMarkdown
            self.subject = subject
            self.updatedBy = updatedBy
            self.disabled = disabled
        }
    }
}

extension BlueskyContracts3.Tools.Ozone.Communication {
    public enum Reply {}
}

extension BlueskyContracts3.Tools.Ozone.Communication.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTemplates: Hashable, Sendable, JSON.Coded {
        @Named("communicationTemplates")
        public var communicationTemplates: [Bluesky.ToolsOzoneCommunicationDefsTemplateView]

        public init(communicationTemplates: [Bluesky.ToolsOzoneCommunicationDefsTemplateView]) {
            self.communicationTemplates = communicationTemplates
        }
    }
}
