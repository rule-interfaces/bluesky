public import Bluesky
public import Bluesky_API_Contracts_2
public import Bluesky_Types
public import Bluesky_Types_1

extension Bluesky.Path.Com.Atproto {
    public struct Moderation: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Com.Atproto {
    public var moderation: Bluesky.Path.Com.Atproto.Moderation { .init(contract: contract) }
}

extension Bluesky.Path.Com.Atproto.Moderation {
    public func createReport(
        reasonType: BlueskyContracts2.Com.Atproto.Moderation.Request.CreateReport.ReasonType,
        subject: BlueskyContracts2.Com.Atproto.Moderation.Request.CreateReport.Subject,
        reason: String? = nil,
        modTool: Bluesky.ComAtprotoModerationCreateReportModTool? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts2.Com.Atproto.Moderation.Reply.CreateReport {
        try await self.contract.com.atproto.moderation.createReport(
            BlueskyContracts2.Com.Atproto.Moderation.Request.CreateReport(reasonType: reasonType, subject: subject, reason: reason, modTool: modTool)
        )
    }
}
