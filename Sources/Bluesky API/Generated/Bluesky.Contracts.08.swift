public import Bluesky
public import Bluesky_API_Contracts_1
public import Bluesky_Types
public import Coder
public import JSON
public import W3C_DID

extension Bluesky.Path.App.Bsky {
    public struct Contact: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.App.Bsky {
    public var contact: Bluesky.Path.App.Bsky.Contact { .init(contract: contract) }
}

extension Bluesky.Path.App.Bsky.Contact {
    public func dismissMatch(subject: Coder::Coder.Text<W3C.DID>) async throws(Bluesky.Failure) -> JSON {
        try await self.contract.app.bsky.contact.dismissMatch(BlueskyContracts1.App.Bsky.Contact.Request.DismissMatch(subject: subject))
    }

    public func getMatches(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Contact.Reply.GetMatches {
        try await self.contract.app.bsky.contact.getMatches(BlueskyContracts1.App.Bsky.Contact.Request.GetMatchesQuery(limit: limit, cursor: cursor))
    }

    public func getSyncStatus() async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Contact.Reply.GetSyncStatus { try await self.contract.app.bsky.contact.getSyncStatus() }

    public func importContacts(token: String, contacts: [String]) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Contact.Reply.ImportContacts {
        try await self.contract.app.bsky.contact.importContacts(BlueskyContracts1.App.Bsky.Contact.Request.ImportContacts(token: token, contacts: contacts))
    }

    public func removeData(_ request: JSON) async throws(Bluesky.Failure) -> JSON { try await self.contract.app.bsky.contact.removeData(request) }

    public func sendNotification(from: Coder::Coder.Text<W3C.DID>, to: Coder::Coder.Text<W3C.DID>) async throws(Bluesky.Failure) -> JSON {
        try await self.contract.app.bsky.contact.sendNotification(BlueskyContracts1.App.Bsky.Contact.Request.SendNotification(from: from, to: to))
    }

    public func startPhoneVerification(phone: String) async throws(Bluesky.Failure) -> JSON {
        try await self.contract.app.bsky.contact.startPhoneVerification(BlueskyContracts1.App.Bsky.Contact.Request.StartPhoneVerification(phone: phone))
    }

    public func verifyPhone(phone: String, code: String) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Contact.Reply.VerifyPhone {
        try await self.contract.app.bsky.contact.verifyPhone(BlueskyContracts1.App.Bsky.Contact.Request.VerifyPhone(phone: phone, code: code))
    }
}
