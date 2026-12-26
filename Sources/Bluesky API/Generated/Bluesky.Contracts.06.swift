public import Bluesky
public import Bluesky_API_Contracts_1
public import Bluesky_Types
public import Bluesky_Types_1

extension Bluesky.Path.App.Bsky {
    public struct Ageassurance: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.App.Bsky {
    public var ageassurance: Bluesky.Path.App.Bsky.Ageassurance { .init(contract: contract) }
}

extension Bluesky.Path.App.Bsky.Ageassurance {
    public func begin(email: String, language: String, countryCode: String, regionCode: String? = nil) async throws(Bluesky.Failure) -> Bluesky.AppBskyAgeassuranceDefsState {
        try await self.contract.app.bsky.ageassurance.begin(BlueskyContracts1.App.Bsky.Ageassurance.Request.Begin(email: email, language: language, countryCode: countryCode, regionCode: regionCode))
    }

    public func getConfig() async throws(Bluesky.Failure) -> Bluesky.AppBskyAgeassuranceDefsConfig { try await self.contract.app.bsky.ageassurance.getConfig() }

    public func getState(countryCode: String, regionCode: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Ageassurance.Reply.GetState {
        try await self.contract.app.bsky.ageassurance.getState(BlueskyContracts1.App.Bsky.Ageassurance.Request.GetStateQuery(countryCode: countryCode, regionCode: regionCode))
    }
}
