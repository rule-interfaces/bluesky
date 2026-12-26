public import Bluesky
public import Bluesky_API_Contracts_3
public import Bluesky_Types

extension Bluesky.Path.Tools.Ozone {
    public struct Server: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Tools.Ozone {
    public var server: Bluesky.Path.Tools.Ozone.Server { .init(contract: contract) }
}

extension Bluesky.Path.Tools.Ozone.Server {
    public func getCapabilities() async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Server.Reply.GetCapabilities { try await self.contract.tools.ozone.server.getCapabilities() }

    public func getConfig() async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Server.Reply.GetConfig { try await self.contract.tools.ozone.server.getConfig() }
}
