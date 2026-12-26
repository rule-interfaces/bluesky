public import Bluesky
public import Bluesky_API_Contracts_2
public import Bluesky_AT_Protocol
public import Bluesky_Types
public import Byte
public import Coder
public import W3C_DID

extension Bluesky.Path.Com.Atproto {
    public struct Sync: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Com.Atproto {
    public var sync: Bluesky.Path.Com.Atproto.Sync { .init(contract: contract) }
}

extension Bluesky.Path.Com.Atproto.Sync {
    public func getBlob(did: Coder::Coder.Text<W3C.DID>, cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>) async throws(Bluesky.Failure) -> [Byte] {
        try await self.contract.com.atproto.sync.getBlob(BlueskyContracts2.Com.Atproto.Sync.Request.GetBlobQuery(did: did, cid: cid))
    }

    public func getBlocks(did: Coder::Coder.Text<W3C.DID>, cids: [Coder::Coder.Text<Bluesky.ATProtocol.CID>]) async throws(Bluesky.Failure) -> [Byte] {
        try await self.contract.com.atproto.sync.getBlocks(BlueskyContracts2.Com.Atproto.Sync.Request.GetBlocksQuery(did: did, cids: cids))
    }

    public func getCheckout(did: Coder::Coder.Text<W3C.DID>) async throws(Bluesky.Failure) -> [Byte] {
        try await self.contract.com.atproto.sync.getCheckout(BlueskyContracts2.Com.Atproto.Sync.Request.GetCheckoutQuery(did: did))
    }

    public func getHead(did: Coder::Coder.Text<W3C.DID>) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Sync.Reply.GetHead {
        try await self.contract.com.atproto.sync.getHead(BlueskyContracts2.Com.Atproto.Sync.Request.GetHeadQuery(did: did))
    }

    public func getHostStatus(hostname: String) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Sync.Reply.GetHostStatus {
        try await self.contract.com.atproto.sync.getHostStatus(BlueskyContracts2.Com.Atproto.Sync.Request.GetHostStatusQuery(hostname: hostname))
    }

    public func getLatestCommit(did: Coder::Coder.Text<W3C.DID>) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Sync.Reply.GetLatestCommit {
        try await self.contract.com.atproto.sync.getLatestCommit(BlueskyContracts2.Com.Atproto.Sync.Request.GetLatestCommitQuery(did: did))
    }

    public func getRecord(
        did: Coder::Coder.Text<W3C.DID>,
        collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
        rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>
    ) async throws(Bluesky.Failure) -> [Byte] {
        try await self.contract.com.atproto.sync.getRecord(BlueskyContracts2.Com.Atproto.Sync.Request.GetRecordQuery(did: did, collection: collection, rkey: rkey))
    }

    public func getRepo(did: Coder::Coder.Text<W3C.DID>, since: Coder::Coder.Text<Bluesky.ATProtocol.TID>? = nil) async throws(Bluesky.Failure) -> [Byte] {
        try await self.contract.com.atproto.sync.getRepo(BlueskyContracts2.Com.Atproto.Sync.Request.GetRepoQuery(did: did, since: since))
    }

    public func getRepoStatus(did: Coder::Coder.Text<W3C.DID>) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Sync.Reply.GetRepoStatus {
        try await self.contract.com.atproto.sync.getRepoStatus(BlueskyContracts2.Com.Atproto.Sync.Request.GetRepoStatusQuery(did: did))
    }

    public func listBlobs(
        did: Coder::Coder.Text<W3C.DID>,
        since: Coder::Coder.Text<Bluesky.ATProtocol.TID>? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Sync.Reply.ListBlobs {
        try await self.contract.com.atproto.sync.listBlobs(BlueskyContracts2.Com.Atproto.Sync.Request.ListBlobsQuery(did: did, since: since, limit: limit, cursor: cursor))
    }

    public func listHosts(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Sync.Reply.ListHosts {
        try await self.contract.com.atproto.sync.listHosts(BlueskyContracts2.Com.Atproto.Sync.Request.ListHostsQuery(limit: limit, cursor: cursor))
    }

    public func listRepos(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Sync.Reply.ListRepos {
        try await self.contract.com.atproto.sync.listRepos(BlueskyContracts2.Com.Atproto.Sync.Request.ListReposQuery(limit: limit, cursor: cursor))
    }

    public func listReposByCollection(
        collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Sync.Reply.ListReposByCollection {
        try await self.contract.com.atproto.sync.listReposByCollection(BlueskyContracts2.Com.Atproto.Sync.Request.ListReposByCollectionQuery(collection: collection, limit: limit, cursor: cursor))
    }

    public func notifyOfUpdate(hostname: String) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.sync.notifyOfUpdate(BlueskyContracts2.Com.Atproto.Sync.Request.NotifyOfUpdate(hostname: hostname))
    }

    public func requestCrawl(hostname: String) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.sync.requestCrawl(BlueskyContracts2.Com.Atproto.Sync.Request.RequestCrawl(hostname: hostname))
    }
}
