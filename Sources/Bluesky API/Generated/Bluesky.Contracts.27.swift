public import Bluesky
public import Bluesky_API_Contracts_2
public import Bluesky_AT_Protocol
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
public import JSON
public import W3C_DID

extension Bluesky.Path.Com.Atproto {
    public struct Identity: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Com.Atproto {
    public var identity: Bluesky.Path.Com.Atproto.Identity { .init(contract: contract) }
}

extension Bluesky.Path.Com.Atproto.Identity {
    public func getRecommendedDidCredentials() async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Identity.Reply.GetRecommendedDidCredentials {
        try await self.contract.com.atproto.identity.getRecommendedDidCredentials()
    }

    public func refreshIdentity(identifier: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>) async throws(Bluesky.Failure) -> Bluesky.ComAtprotoIdentityDefsIdentityInfo {
        try await self.contract.com.atproto.identity.refreshIdentity(BlueskyContracts2.Com.Atproto.Identity.Request.RefreshIdentity(identifier: identifier))
    }

    public func requestPlcOperationSignature() async throws(Bluesky.Failure) { try await self.contract.com.atproto.identity.requestPlcOperationSignature() }

    public func resolveDid(did: Coder::Coder.Text<W3C.DID>) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Identity.Reply.ResolveDid {
        try await self.contract.com.atproto.identity.resolveDid(BlueskyContracts2.Com.Atproto.Identity.Request.ResolveDidQuery(did: did))
    }

    public func resolveHandle(handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Identity.Reply.ResolveHandle {
        try await self.contract.com.atproto.identity.resolveHandle(BlueskyContracts2.Com.Atproto.Identity.Request.ResolveHandleQuery(handle: handle))
    }

    public func resolveIdentity(identifier: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>) async throws(Bluesky.Failure) -> Bluesky.ComAtprotoIdentityDefsIdentityInfo {
        try await self.contract.com.atproto.identity.resolveIdentity(BlueskyContracts2.Com.Atproto.Identity.Request.ResolveIdentityQuery(identifier: identifier))
    }

    public func signPlcOperation(
        token: String? = nil,
        rotationKeys: [String]? = nil,
        alsoKnownAs: [String]? = nil,
        verificationMethods: JSON? = nil,
        services: JSON? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Identity.Reply.SignPlcOperation {
        try await self.contract.com.atproto.identity.signPlcOperation(
            BlueskyContracts2.Com.Atproto.Identity.Request.SignPlcOperation(
                token: token,
                rotationKeys: rotationKeys,
                alsoKnownAs: alsoKnownAs,
                verificationMethods: verificationMethods,
                services: services
            )
        )
    }

    public func submitPlcOperation(operation: JSON) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.identity.submitPlcOperation(BlueskyContracts2.Com.Atproto.Identity.Request.SubmitPlcOperation(operation: operation))
    }

    public func updateHandle(handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.identity.updateHandle(BlueskyContracts2.Com.Atproto.Identity.Request.UpdateHandle(handle: handle))
    }
}
