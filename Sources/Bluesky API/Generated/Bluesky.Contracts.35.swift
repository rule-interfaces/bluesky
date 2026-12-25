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
    public struct Communication: Communication.Interface, Sendable {
        public protocol Interface {
            func createTemplate(_ request: Bluesky.API.Tools.Ozone.Communication.Request.CreateTemplate) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneCommunicationDefsTemplateView
            func deleteTemplate(_ request: Bluesky.API.Tools.Ozone.Communication.Request.DeleteTemplate) async throws(Bluesky.Failure)
            func listTemplates() async throws(Bluesky.Failure) -> Bluesky.API.Tools.Ozone.Communication.Reply.ListTemplates
            func updateTemplate(_ request: Bluesky.API.Tools.Ozone.Communication.Request.UpdateTemplate) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneCommunicationDefsTemplateView
        }
    }
}

extension Bluesky.API.Tools.Ozone.Communication: HTTP.Interface {}

extension Bluesky.API.Tools.Ozone.Communication.CreateTemplate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.communication.createTemplate"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Communication.Request.CreateTemplate.self)
    }
}

extension Bluesky.API.Tools.Ozone.Communication.DeleteTemplate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.communication.deleteTemplate"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Communication.Request.DeleteTemplate.self)
    }
}

extension Bluesky.API.Tools.Ozone.Communication.ListTemplates: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/tools.ozone.communication.listTemplates"
    }
}

extension Bluesky.API.Tools.Ozone.Communication.UpdateTemplate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/tools.ozone.communication.updateTemplate"
        HTTP.Body.json(Bluesky.API.Tools.Ozone.Communication.Request.UpdateTemplate.self)
    }
}

extension Bluesky.API.Tools.Ozone.Communication {
    public enum Request {}
}

extension Bluesky.API.Tools.Ozone.Communication.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTemplate: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("contentMarkdown")
        public var contentMarkdown: String
        public var subject: String
        public var lang: String?
        @Named("createdBy")
        public var createdBy: String?

        public init(name: String, contentMarkdown: String, subject: String, lang: String? = nil, createdBy: String? = nil) {
            self.name = name
            self.contentMarkdown = contentMarkdown
            self.subject = subject
            self.lang = lang
            self.createdBy = createdBy
        }
    }
}

extension Bluesky.API.Tools.Ozone.Communication.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteTemplate: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Bluesky.API.Tools.Ozone.Communication.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateTemplate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String?
        public var lang: String?
        @Named("contentMarkdown")
        public var contentMarkdown: String?
        public var subject: String?
        @Named("updatedBy")
        public var updatedBy: String?
        public var disabled: Bool?

        public init(id: String, name: String? = nil, lang: String? = nil, contentMarkdown: String? = nil, subject: String? = nil, updatedBy: String? = nil, disabled: Bool? = nil) {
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

extension Bluesky.API.Tools.Ozone.Communication {
    public enum Reply {}
}

extension Bluesky.API.Tools.Ozone.Communication.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTemplates: Hashable, Sendable, JSON.Coded {
        @Named("communicationTemplates")
        public var communicationTemplates: [Bluesky.ToolsOzoneCommunicationDefsTemplateView]

        public init(communicationTemplates: [Bluesky.ToolsOzoneCommunicationDefsTemplateView]) {
            self.communicationTemplates = communicationTemplates
        }
    }
}
