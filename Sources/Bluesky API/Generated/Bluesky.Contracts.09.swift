public import Bluesky
public import Bluesky_API_Contracts_1
public import Bluesky_AT_Protocol
public import Bluesky_Types
public import Coder

extension Bluesky.Path.App.Bsky {
    public struct Draft: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.App.Bsky {
    public var draft: Bluesky.Path.App.Bsky.Draft { .init(contract: contract) }
}

extension Bluesky.Path.App.Bsky.Draft {
    public func createDraft(draft: Bluesky.AppBskyDraftDefsDraft) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Draft.Reply.CreateDraft {
        try await self.contract.app.bsky.draft.createDraft(BlueskyContracts1.App.Bsky.Draft.Request.CreateDraft(draft: draft))
    }

    public func deleteDraft(id: Coder::Coder.Text<Bluesky.ATProtocol.TID>) async throws(Bluesky.Failure) {
        try await self.contract.app.bsky.draft.deleteDraft(BlueskyContracts1.App.Bsky.Draft.Request.DeleteDraft(id: id))
    }

    public func getDrafts(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Draft.Reply.GetDrafts {
        try await self.contract.app.bsky.draft.getDrafts(BlueskyContracts1.App.Bsky.Draft.Request.GetDraftsQuery(limit: limit, cursor: cursor))
    }

    public func updateDraft(draft: Bluesky.AppBskyDraftDefsDraftWithId) async throws(Bluesky.Failure) {
        try await self.contract.app.bsky.draft.updateDraft(BlueskyContracts1.App.Bsky.Draft.Request.UpdateDraft(draft: draft))
    }
}
