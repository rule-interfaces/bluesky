public import Bluesky
public import Bluesky_API_Contracts_3
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
public import IETF_RFC_5646
public import W3C_DID

extension Bluesky.Path.Tools.Ozone {
    public struct Communication: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Tools.Ozone {
    public var communication: Bluesky.Path.Tools.Ozone.Communication { .init(contract: contract) }
}

extension Bluesky.Path.Tools.Ozone.Communication {
    public func createTemplate(
        name: String,
        contentMarkdown: String,
        subject: String,
        lang: Coder::Coder.Text<IETF.RFC.`5646`.Tag>? = nil,
        createdBy: Coder::Coder.Text<W3C.DID>? = nil
    ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneCommunicationDefsTemplateView {
        try await self.contract.tools.ozone.communication.createTemplate(
            BlueskyContracts3.Tools.Ozone.Communication.Request.CreateTemplate(name: name, contentMarkdown: contentMarkdown, subject: subject, lang: lang, createdBy: createdBy)
        )
    }

    public func deleteTemplate(id: String) async throws(Bluesky.Failure) {
        try await self.contract.tools.ozone.communication.deleteTemplate(BlueskyContracts3.Tools.Ozone.Communication.Request.DeleteTemplate(id: id))
    }

    public func listTemplates() async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Communication.Reply.ListTemplates { try await self.contract.tools.ozone.communication.listTemplates() }

    public func updateTemplate(
        id: String,
        name: String? = nil,
        lang: Coder::Coder.Text<IETF.RFC.`5646`.Tag>? = nil,
        contentMarkdown: String? = nil,
        subject: String? = nil,
        updatedBy: Coder::Coder.Text<W3C.DID>? = nil,
        disabled: Bool? = nil
    ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneCommunicationDefsTemplateView {
        try await self.contract.tools.ozone.communication.updateTemplate(
            BlueskyContracts3.Tools.Ozone.Communication.Request.UpdateTemplate(
                id: id,
                name: name,
                lang: lang,
                contentMarkdown: contentMarkdown,
                subject: subject,
                updatedBy: updatedBy,
                disabled: disabled
            )
        )
    }
}
