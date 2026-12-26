public import Bluesky
public import Bluesky_API_Contracts_2
public import Bluesky_AT_Protocol
public import Bluesky_Types
public import Bluesky_Types_1
public import Byte
public import Coder
public import JSON
public import W3C_DID

extension Bluesky.Path.Com.Atproto {
    public struct Space: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Com.Atproto {
    public var space: Bluesky.Path.Com.Atproto.Space { .init(contract: contract) }
}

extension Bluesky.Path.Com.Atproto.Space {
    public func applyWrites(
        space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
        repo: Coder::Coder.Text<W3C.DID>,
        writes: [BlueskyContracts2.Com.Atproto.Space.Request.ApplyWrites.Writes],
        validate: Bool? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.ApplyWrites {
        try await self.contract.com.atproto.space.applyWrites(BlueskyContracts2.Com.Atproto.Space.Request.ApplyWrites(space: space, repo: repo, writes: writes, validate: validate))
    }

    public func authorizeSpaceSync(
        space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
        credentialKey: String,
        delegationToken: String? = nil,
        clientAttestation: String? = nil,
        notify: Bluesky.ComAtprotoSpaceAuthorizeSpaceSyncNotify? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.AuthorizeSpaceSync {
        try await self.contract.com.atproto.space.authorizeSpaceSync(
            BlueskyContracts2.Com.Atproto.Space.Request.AuthorizeSpaceSync(
                space: space,
                credentialKey: credentialKey,
                delegationToken: delegationToken,
                clientAttestation: clientAttestation,
                notify: notify
            )
        )
    }

    public func clearRecords(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>, repo: Coder::Coder.Text<W3C.DID>) async throws(Bluesky.Failure) -> JSON {
        try await self.contract.com.atproto.space.clearRecords(BlueskyContracts2.Com.Atproto.Space.Request.ClearRecords(space: space, repo: repo))
    }

    public func confirmRegistration(
        space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
        token: String,
        challenge: String
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.ConfirmRegistration {
        try await self.contract.com.atproto.space.confirmRegistration(BlueskyContracts2.Com.Atproto.Space.Request.ConfirmRegistration(space: space, token: token, challenge: challenge))
    }

    public func createRecord(
        space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
        repo: Coder::Coder.Text<W3C.DID>,
        collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
        record: JSON,
        rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>? = nil,
        validate: Bool? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.CreateRecord {
        try await self.contract.com.atproto.space.createRecord(
            BlueskyContracts2.Com.Atproto.Space.Request.CreateRecord(space: space, repo: repo, collection: collection, record: record, rkey: rkey, validate: validate)
        )
    }

    public func createSpace(
        spaceType: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
        policy: BlueskyContracts2.Com.Atproto.Space.Request.CreateSpace.Policy,
        skey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.CreateSpace {
        try await self.contract.com.atproto.space.createSpace(BlueskyContracts2.Com.Atproto.Space.Request.CreateSpace(spaceType: spaceType, policy: policy, skey: skey))
    }

    public func deleteRecord(
        space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
        repo: Coder::Coder.Text<W3C.DID>,
        collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
        rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>
    ) async throws(Bluesky.Failure) -> JSON {
        try await self.contract.com.atproto.space.deleteRecord(BlueskyContracts2.Com.Atproto.Space.Request.DeleteRecord(space: space, repo: repo, collection: collection, rkey: rkey))
    }

    public func deleteSpace(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.space.deleteSpace(BlueskyContracts2.Com.Atproto.Space.Request.DeleteSpace(space: space))
    }

    public func exportSpaceMeta(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>) async throws(Bluesky.Failure) -> [Byte] {
        try await self.contract.com.atproto.space.exportSpaceMeta(BlueskyContracts2.Com.Atproto.Space.Request.ExportSpaceMetaQuery(space: space))
    }

    public func getBlob(
        space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
        repo: Coder::Coder.Text<W3C.DID>,
        cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
    ) async throws(Bluesky.Failure) -> [Byte] {
        try await self.contract.com.atproto.space.getBlob(BlueskyContracts2.Com.Atproto.Space.Request.GetBlobQuery(space: space, repo: repo, cid: cid))
    }

    public func getDelegationToken(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.GetDelegationToken {
        try await self.contract.com.atproto.space.getDelegationToken(BlueskyContracts2.Com.Atproto.Space.Request.GetDelegationTokenQuery(space: space))
    }

    public func getLatestCommit(
        space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
        repo: Coder::Coder.Text<W3C.DID>
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.GetLatestCommit {
        try await self.contract.com.atproto.space.getLatestCommit(BlueskyContracts2.Com.Atproto.Space.Request.GetLatestCommitQuery(space: space, repo: repo))
    }

    public func getRecord(
        space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
        repo: Coder::Coder.Text<W3C.DID>,
        collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
        rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.GetRecord {
        try await self.contract.com.atproto.space.getRecord(BlueskyContracts2.Com.Atproto.Space.Request.GetRecordQuery(space: space, repo: repo, collection: collection, rkey: rkey))
    }

    public func getRepo(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>, repo: Coder::Coder.Text<W3C.DID>) async throws(Bluesky.Failure) -> [Byte] {
        try await self.contract.com.atproto.space.getRepo(BlueskyContracts2.Com.Atproto.Space.Request.GetRepoQuery(space: space, repo: repo))
    }

    public func getSpace(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.GetSpace {
        try await self.contract.com.atproto.space.getSpace(BlueskyContracts2.Com.Atproto.Space.Request.GetSpaceQuery(space: space))
    }

    public func importRepo(_ request: [Byte]) async throws(Bluesky.Failure) { try await self.contract.com.atproto.space.importRepo(request) }

    public func importSpaceMeta(_ request: [Byte]) async throws(Bluesky.Failure) { try await self.contract.com.atproto.space.importSpaceMeta(request) }

    public func listBlobs(
        space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
        repo: Coder::Coder.Text<W3C.DID>,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.ListBlobs {
        try await self.contract.com.atproto.space.listBlobs(BlueskyContracts2.Com.Atproto.Space.Request.ListBlobsQuery(space: space, repo: repo, limit: limit, cursor: cursor))
    }

    public func listRecords(
        space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
        repo: Coder::Coder.Text<W3C.DID>,
        collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        excludeValues: Bool? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.ListRecords {
        try await self.contract.com.atproto.space.listRecords(
            BlueskyContracts2.Com.Atproto.Space.Request.ListRecordsQuery(space: space, repo: repo, collection: collection, limit: limit, cursor: cursor, excludeValues: excludeValues)
        )
    }

    public func listRepoOps(
        space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
        repo: Coder::Coder.Text<W3C.DID>,
        since: Coder::Coder.Text<Bluesky.ATProtocol.TID>? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        excludeValues: Bool? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.ListRepoOps {
        try await self.contract.com.atproto.space.listRepoOps(
            BlueskyContracts2.Com.Atproto.Space.Request.ListRepoOpsQuery(space: space, repo: repo, since: since, limit: limit, cursor: cursor, excludeValues: excludeValues)
        )
    }

    public func listSpaces(
        spaceDid: Coder::Coder.Text<W3C.DID>? = nil,
        spaceType: Coder::Coder.Text<Bluesky.ATProtocol.NSID>? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.ListSpaces {
        try await self.contract.com.atproto.space.listSpaces(BlueskyContracts2.Com.Atproto.Space.Request.ListSpacesQuery(spaceDid: spaceDid, spaceType: spaceType, limit: limit, cursor: cursor))
    }

    public func listWriters(
        space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.ListWriters {
        try await self.contract.com.atproto.space.listWriters(BlueskyContracts2.Com.Atproto.Space.Request.ListWritersQuery(space: space, limit: limit, cursor: cursor))
    }

    public func notifyCredentialsRevoked(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>, credentials: [String]) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.space.notifyCredentialsRevoked(BlueskyContracts2.Com.Atproto.Space.Request.NotifyCredentialsRevoked(space: space, credentials: credentials))
    }

    public func notifyRepoUpdate(
        space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
        repo: Coder::Coder.Text<W3C.DID>,
        repoRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>,
        data: BlueskyContracts2.Com.Atproto.Space.Request.NotifyRepoUpdate.Data
    ) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.space.notifyRepoUpdate(BlueskyContracts2.Com.Atproto.Space.Request.NotifyRepoUpdate(space: space, repo: repo, repoRev: repoRev, data: data))
    }

    public func notifySpaceUpdate(
        space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
        token: String,
        update: BlueskyContracts2.Com.Atproto.Space.Request.NotifySpaceUpdate.Update
    ) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.space.notifySpaceUpdate(BlueskyContracts2.Com.Atproto.Space.Request.NotifySpaceUpdate(space: space, token: token, update: update))
    }

    public func putRecord(
        space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
        repo: Coder::Coder.Text<W3C.DID>,
        collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>,
        rkey: Coder::Coder.Text<Bluesky.ATProtocol.Record.Key>,
        record: JSON,
        validate: Bool? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Space.Reply.PutRecord {
        try await self.contract.com.atproto.space.putRecord(
            BlueskyContracts2.Com.Atproto.Space.Request.PutRecord(space: space, repo: repo, collection: collection, rkey: rkey, record: record, validate: validate)
        )
    }

    public func removeWriter(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>, repo: Coder::Coder.Text<W3C.DID>) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.space.removeWriter(BlueskyContracts2.Com.Atproto.Space.Request.RemoveWriter(space: space, repo: repo))
    }

    public func updateSpace(space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>, policy: BlueskyContracts2.Com.Atproto.Space.Request.UpdateSpace.Policy) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.space.updateSpace(BlueskyContracts2.Com.Atproto.Space.Request.UpdateSpace(space: space, policy: policy))
    }
}
