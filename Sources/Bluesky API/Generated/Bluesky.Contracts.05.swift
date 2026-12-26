public import Bluesky
public import Bluesky_API_Contracts_1
public import Bluesky_AT_Protocol
public import Bluesky_Types
public import Coder

extension Bluesky.Path.App.Bsky {
    public struct Actor: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.App.Bsky {
    public var actor: Bluesky.Path.App.Bsky.Actor { .init(contract: contract) }
}

extension Bluesky.Path.App.Bsky.Actor {
    public func getPreferences() async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Actor.Reply.GetPreferences { try await self.contract.app.bsky.actor.getPreferences() }

    public func getProfile(actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>) async throws(Bluesky.Failure) -> Bluesky.AppBskyActorDefsProfileViewDetailed {
        try await self.contract.app.bsky.actor.getProfile(BlueskyContracts1.App.Bsky.Actor.Request.GetProfileQuery(actor: actor))
    }

    public func getProfiles(actors: [Coder::Coder.Text<Bluesky.ATProtocol.Identifier>]) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Actor.Reply.GetProfiles {
        try await self.contract.app.bsky.actor.getProfiles(BlueskyContracts1.App.Bsky.Actor.Request.GetProfilesQuery(actors: actors))
    }

    public func getSuggestions(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Actor.Reply.GetSuggestions {
        try await self.contract.app.bsky.actor.getSuggestions(BlueskyContracts1.App.Bsky.Actor.Request.GetSuggestionsQuery(limit: limit, cursor: cursor))
    }

    public func putPreferences(preferences: [BlueskyContracts1.App.Bsky.Actor.Request.PutPreferences.Preferences]) async throws(Bluesky.Failure) {
        try await self.contract.app.bsky.actor.putPreferences(BlueskyContracts1.App.Bsky.Actor.Request.PutPreferences(preferences: preferences))
    }

    public func searchActors(term: String? = nil, q: String? = nil, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Actor.Reply.SearchActors {
        try await self.contract.app.bsky.actor.searchActors(BlueskyContracts1.App.Bsky.Actor.Request.SearchActorsQuery(term: term, q: q, limit: limit, cursor: cursor))
    }

    public func searchActorsTypeahead(term: String? = nil, q: String? = nil, limit: Int64? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Actor.Reply.SearchActorsTypeahead {
        try await self.contract.app.bsky.actor.searchActorsTypeahead(BlueskyContracts1.App.Bsky.Actor.Request.SearchActorsTypeaheadQuery(term: term, q: q, limit: limit))
    }
}
