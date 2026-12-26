public import Bluesky
public import Bluesky_API_Contracts_2
public import Bluesky_AT_Protocol
public import Bluesky_Types
public import Coder
public import IETF_RFC_3339
public import JSON

extension Bluesky.Path.Com.Atproto {
    public struct Temp: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Com.Atproto {
    public var temp: Bluesky.Path.Com.Atproto.Temp { .init(contract: contract) }
}

extension Bluesky.Path.Com.Atproto.Temp {
    public func addReservedHandle(handle: String) async throws(Bluesky.Failure) -> JSON {
        try await self.contract.com.atproto.temp.addReservedHandle(BlueskyContracts2.Com.Atproto.Temp.Request.AddReservedHandle(handle: handle))
    }

    public func checkHandleAvailability(
        handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>,
        email: String? = nil,
        birthDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Temp.Reply.CheckHandleAvailability {
        try await self.contract.com.atproto.temp.checkHandleAvailability(BlueskyContracts2.Com.Atproto.Temp.Request.CheckHandleAvailabilityQuery(handle: handle, email: email, birthDate: birthDate))
    }

    public func checkSignupQueue() async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Temp.Reply.CheckSignupQueue { try await self.contract.com.atproto.temp.checkSignupQueue() }

    public func dereferenceScope(scope: String) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Temp.Reply.DereferenceScope {
        try await self.contract.com.atproto.temp.dereferenceScope(BlueskyContracts2.Com.Atproto.Temp.Request.DereferenceScopeQuery(scope: scope))
    }

    public func fetchLabels(since: Int64? = nil, limit: Int64? = nil) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Temp.Reply.FetchLabels {
        try await self.contract.com.atproto.temp.fetchLabels(BlueskyContracts2.Com.Atproto.Temp.Request.FetchLabelsQuery(since: since, limit: limit))
    }

    public func requestPhoneVerification(phoneNumber: String) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.temp.requestPhoneVerification(BlueskyContracts2.Com.Atproto.Temp.Request.RequestPhoneVerification(phoneNumber: phoneNumber))
    }

    public func revokeAccountCredentials(account: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>) async throws(Bluesky.Failure) {
        try await self.contract.com.atproto.temp.revokeAccountCredentials(BlueskyContracts2.Com.Atproto.Temp.Request.RevokeAccountCredentials(account: account))
    }
}
