public import Bluesky
public import Bluesky_API_Contracts_2
public import Bluesky_AT_Protocol
public import Bluesky_Types
public import Byte
public import Coder
public import JSON

extension Bluesky.Path.Com.Atproto {
    public struct Repo: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Com.Atproto {
    public var repo: Bluesky.Path.Com.Atproto.Repo { .init(contract: contract) }
}

extension Bluesky.Path.Com.Atproto.Repo {
    public func applyWrites(
        repo: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>,
        writes: [BlueskyContracts2.Com.Atproto.Repo.Request.ApplyWrites.Writes],
        validate: Bool? = nil,
        swapCommit: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Repo.Reply.ApplyWrites {
        try await self.contract.com.atproto.repo.applyWrites(BlueskyContracts2.Com.Atproto.Repo.Request.ApplyWrites(repo: repo, writes: writes, validate: validate, swapCommit: swapCommit))
    }

    public func createRecord(
        repo: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>,
        collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
        record: JSON,
        rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>? = nil,
        validate: Bool? = nil,
        swapCommit: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Repo.Reply.CreateRecord {
        try await self.contract.com.atproto.repo.createRecord(
            BlueskyContracts2.Com.Atproto.Repo.Request.CreateRecord(repo: repo, collection: collection, record: record, rkey: rkey, validate: validate, swapCommit: swapCommit)
        )
    }

    public func deleteRecord(
        repo: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>,
        collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
        rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>,
        swapRecord: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil,
        swapCommit: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Repo.Reply.DeleteRecord {
        try await self.contract.com.atproto.repo.deleteRecord(
            BlueskyContracts2.Com.Atproto.Repo.Request.DeleteRecord(repo: repo, collection: collection, rkey: rkey, swapRecord: swapRecord, swapCommit: swapCommit)
        )
    }

    public func describeRepo(repo: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Repo.Reply.DescribeRepo {
        try await self.contract.com.atproto.repo.describeRepo(BlueskyContracts2.Com.Atproto.Repo.Request.DescribeRepoQuery(repo: repo))
    }

    public func getRecord(
        repo: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>,
        collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
        rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>,
        cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Repo.Reply.GetRecord {
        try await self.contract.com.atproto.repo.getRecord(BlueskyContracts2.Com.Atproto.Repo.Request.GetRecordQuery(repo: repo, collection: collection, rkey: rkey, cid: cid))
    }

    public func importRepo(_ request: [Byte]) async throws(Bluesky.Failure) { try await self.contract.com.atproto.repo.importRepo(request) }

    public func listMissingBlobs(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Repo.Reply.ListMissingBlobs {
        try await self.contract.com.atproto.repo.listMissingBlobs(BlueskyContracts2.Com.Atproto.Repo.Request.ListMissingBlobsQuery(limit: limit, cursor: cursor))
    }

    public func listRecords(
        repo: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>,
        collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
        limit: Int64? = nil,
        cursor: String? = nil,
        reverse: Bool? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Repo.Reply.ListRecords {
        try await self.contract.com.atproto.repo.listRecords(
            BlueskyContracts2.Com.Atproto.Repo.Request.ListRecordsQuery(repo: repo, collection: collection, limit: limit, cursor: cursor, reverse: reverse)
        )
    }

    public func putRecord(
        repo: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>,
        collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
        rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>,
        record: JSON,
        validate: Bool? = nil,
        swapRecord: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil,
        swapCommit: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Repo.Reply.PutRecord {
        try await self.contract.com.atproto.repo.putRecord(
            BlueskyContracts2.Com.Atproto.Repo.Request.PutRecord(repo: repo, collection: collection, rkey: rkey, record: record, validate: validate, swapRecord: swapRecord, swapCommit: swapCommit)
        )
    }

    public func uploadBlob(_ request: [Byte]) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Repo.Reply.UploadBlob { try await self.contract.com.atproto.repo.uploadBlob(request) }
}
