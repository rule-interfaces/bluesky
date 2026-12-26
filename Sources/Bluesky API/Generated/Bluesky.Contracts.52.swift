public import Bluesky
public import Bluesky_API_Contracts_3
public import Bluesky_AT_Protocol
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
public import IETF_RFC_3339
public import W3C_DID

extension Bluesky.Path.Tools.Ozone {
    public struct Verification: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Tools.Ozone {
    public var verification: Bluesky.Path.Tools.Ozone.Verification { .init(contract: contract) }
}

extension Bluesky.Path.Tools.Ozone.Verification {
    public func grantVerifications(
        verifications: [Bluesky.ToolsOzoneVerificationGrantVerificationsVerificationInput]
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Verification.Reply.GrantVerifications {
        try await self.contract.tools.ozone.verification.grantVerifications(BlueskyContracts3.Tools.Ozone.Verification.Request.GrantVerifications(verifications: verifications))
    }

    public func listVerifications(
        cursor: String? = nil,
        limit: Int64? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        issuers: [Coder::Coder.Text<W3C.DID>]? = nil,
        subjects: [Coder::Coder.Text<W3C.DID>]? = nil,
        sortDirection: BlueskyContracts3.Tools.Ozone.Verification.Request.ListVerificationsQuery.SortDirection? = nil,
        isRevoked: Bool? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Verification.Reply.ListVerifications {
        try await self.contract.tools.ozone.verification.listVerifications(
            BlueskyContracts3.Tools.Ozone.Verification.Request.ListVerificationsQuery(
                cursor: cursor,
                limit: limit,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                issuers: issuers,
                subjects: subjects,
                sortDirection: sortDirection,
                isRevoked: isRevoked
            )
        )
    }

    public func revokeVerifications(
        uris: [Coder::Coder.Text<Bluesky.ATProtocol.URI>],
        revokeReason: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Verification.Reply.RevokeVerifications {
        try await self.contract.tools.ozone.verification.revokeVerifications(BlueskyContracts3.Tools.Ozone.Verification.Request.RevokeVerifications(uris: uris, revokeReason: revokeReason))
    }
}
