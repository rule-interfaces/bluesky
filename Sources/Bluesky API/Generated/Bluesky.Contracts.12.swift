public import Bluesky
public import Bluesky_API_Contracts_1
public import Bluesky_AT_Protocol
public import Bluesky_Types
public import Coder

extension Bluesky.Path.App.Bsky {
    public struct Graph: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.App.Bsky {
    public var graph: Bluesky.Path.App.Bsky.Graph { .init(contract: contract) }
}

extension Bluesky.Path.App.Bsky.Graph {
    public func getActorStarterPacks(
        actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetActorStarterPacks {
        try await self.contract.app.bsky.graph.getActorStarterPacks(BlueskyContracts1.App.Bsky.Graph.Request.GetActorStarterPacksQuery(actor: actor, limit: limit, cursor: cursor))
    }

    public func getBlocks(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetBlocks {
        try await self.contract.app.bsky.graph.getBlocks(BlueskyContracts1.App.Bsky.Graph.Request.GetBlocksQuery(limit: limit, cursor: cursor))
    }

    public func getFollowers(
        actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>,
        limit: Int64? = nil,
        cursor: String? = nil,
        sort: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetFollowers {
        try await self.contract.app.bsky.graph.getFollowers(BlueskyContracts1.App.Bsky.Graph.Request.GetFollowersQuery(actor: actor, limit: limit, cursor: cursor, sort: sort))
    }

    public func getFollows(
        actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>,
        limit: Int64? = nil,
        cursor: String? = nil,
        sort: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetFollows {
        try await self.contract.app.bsky.graph.getFollows(BlueskyContracts1.App.Bsky.Graph.Request.GetFollowsQuery(actor: actor, limit: limit, cursor: cursor, sort: sort))
    }

    public func getKnownFollowers(
        actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetKnownFollowers {
        try await self.contract.app.bsky.graph.getKnownFollowers(BlueskyContracts1.App.Bsky.Graph.Request.GetKnownFollowersQuery(actor: actor, limit: limit, cursor: cursor))
    }

    public func getList(list: Coder::Coder.Text<Bluesky.ATProtocol.URI>, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetList {
        try await self.contract.app.bsky.graph.getList(BlueskyContracts1.App.Bsky.Graph.Request.GetListQuery(list: list, limit: limit, cursor: cursor))
    }

    public func getListBlocks(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetListBlocks {
        try await self.contract.app.bsky.graph.getListBlocks(BlueskyContracts1.App.Bsky.Graph.Request.GetListBlocksQuery(limit: limit, cursor: cursor))
    }

    public func getListMutes(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetListMutes {
        try await self.contract.app.bsky.graph.getListMutes(BlueskyContracts1.App.Bsky.Graph.Request.GetListMutesQuery(limit: limit, cursor: cursor))
    }

    public func getLists(
        actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>,
        limit: Int64? = nil,
        cursor: String? = nil,
        purposes: [String]? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetLists {
        try await self.contract.app.bsky.graph.getLists(BlueskyContracts1.App.Bsky.Graph.Request.GetListsQuery(actor: actor, limit: limit, cursor: cursor, purposes: purposes))
    }

    public func getListsWithMembership(
        actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>,
        limit: Int64? = nil,
        cursor: String? = nil,
        purposes: [String]? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetListsWithMembership {
        try await self.contract.app.bsky.graph.getListsWithMembership(
            BlueskyContracts1.App.Bsky.Graph.Request.GetListsWithMembershipQuery(actor: actor, limit: limit, cursor: cursor, purposes: purposes)
        )
    }

    public func getMutes(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetMutes {
        try await self.contract.app.bsky.graph.getMutes(BlueskyContracts1.App.Bsky.Graph.Request.GetMutesQuery(limit: limit, cursor: cursor))
    }

    public func getRelationships(
        actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>,
        others: [Coder::Coder.Text<Bluesky.ATProtocol.Identifier>]? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetRelationships {
        try await self.contract.app.bsky.graph.getRelationships(BlueskyContracts1.App.Bsky.Graph.Request.GetRelationshipsQuery(actor: actor, others: others))
    }

    public func getStarterPack(starterPack: Coder::Coder.Text<Bluesky.ATProtocol.URI>) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetStarterPack {
        try await self.contract.app.bsky.graph.getStarterPack(BlueskyContracts1.App.Bsky.Graph.Request.GetStarterPackQuery(starterPack: starterPack))
    }

    public func getStarterPacks(uris: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetStarterPacks {
        try await self.contract.app.bsky.graph.getStarterPacks(BlueskyContracts1.App.Bsky.Graph.Request.GetStarterPacksQuery(uris: uris))
    }

    public func getStarterPacksWithMembership(
        actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetStarterPacksWithMembership {
        try await self.contract.app.bsky.graph.getStarterPacksWithMembership(BlueskyContracts1.App.Bsky.Graph.Request.GetStarterPacksWithMembershipQuery(actor: actor, limit: limit, cursor: cursor))
    }

    public func getSuggestedFollowsByActor(actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.GetSuggestedFollowsByActor {
        try await self.contract.app.bsky.graph.getSuggestedFollowsByActor(BlueskyContracts1.App.Bsky.Graph.Request.GetSuggestedFollowsByActorQuery(actor: actor))
    }

    public func muteActor(actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>, onlyReposts: Bool? = nil, onlyQuoteposts: Bool? = nil) async throws(Bluesky.Failure) {
        try await self.contract.app.bsky.graph.muteActor(BlueskyContracts1.App.Bsky.Graph.Request.MuteActor(actor: actor, onlyReposts: onlyReposts, onlyQuoteposts: onlyQuoteposts))
    }

    public func muteActorList(list: Coder::Coder.Text<Bluesky.ATProtocol.URI>) async throws(Bluesky.Failure) {
        try await self.contract.app.bsky.graph.muteActorList(BlueskyContracts1.App.Bsky.Graph.Request.MuteActorList(list: list))
    }

    public func muteThread(root: Coder::Coder.Text<Bluesky.ATProtocol.URI>) async throws(Bluesky.Failure) {
        try await self.contract.app.bsky.graph.muteThread(BlueskyContracts1.App.Bsky.Graph.Request.MuteThread(root: root))
    }

    public func searchStarterPacks(q: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.SearchStarterPacks {
        try await self.contract.app.bsky.graph.searchStarterPacks(BlueskyContracts1.App.Bsky.Graph.Request.SearchStarterPacksQuery(q: q, limit: limit, cursor: cursor))
    }

    public func searchStarterPacksV2(q: String, limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Graph.Reply.SearchStarterPacksV2 {
        try await self.contract.app.bsky.graph.searchStarterPacksV2(BlueskyContracts1.App.Bsky.Graph.Request.SearchStarterPacksV2Query(q: q, limit: limit, cursor: cursor))
    }

    public func unmuteActor(actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>) async throws(Bluesky.Failure) {
        try await self.contract.app.bsky.graph.unmuteActor(BlueskyContracts1.App.Bsky.Graph.Request.UnmuteActor(actor: actor))
    }

    public func unmuteActorList(list: Coder::Coder.Text<Bluesky.ATProtocol.URI>) async throws(Bluesky.Failure) {
        try await self.contract.app.bsky.graph.unmuteActorList(BlueskyContracts1.App.Bsky.Graph.Request.UnmuteActorList(list: list))
    }

    public func unmuteThread(root: Coder::Coder.Text<Bluesky.ATProtocol.URI>) async throws(Bluesky.Failure) {
        try await self.contract.app.bsky.graph.unmuteThread(BlueskyContracts1.App.Bsky.Graph.Request.UnmuteThread(root: root))
    }
}
