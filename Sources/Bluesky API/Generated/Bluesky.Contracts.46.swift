public import Bluesky
public import Bluesky_API_Contracts_3
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
public import W3C_DID

extension Bluesky.Path.Tools.Ozone {
    public struct Safelink: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.Tools.Ozone {
    public var safelink: Bluesky.Path.Tools.Ozone.Safelink { .init(contract: contract) }
}

extension Bluesky.Path.Tools.Ozone.Safelink {
    public func addRule(
        url: String,
        pattern: BlueskyContracts3.Tools.Ozone.Safelink.Request.AddRule.Pattern,
        action: BlueskyContracts3.Tools.Ozone.Safelink.Request.AddRule.Action,
        reason: BlueskyContracts3.Tools.Ozone.Safelink.Request.AddRule.Reason,
        source: String? = nil,
        comment: String? = nil,
        createdBy: Coder::Coder.Text<W3C.DID>? = nil
    ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneSafelinkDefsEvent {
        try await self.contract.tools.ozone.safelink.addRule(
            BlueskyContracts3.Tools.Ozone.Safelink.Request.AddRule(url: url, pattern: pattern, action: action, reason: reason, source: source, comment: comment, createdBy: createdBy)
        )
    }

    public func queryEvents(
        cursor: String? = nil,
        limit: Int64? = nil,
        urls: [String]? = nil,
        patternType: String? = nil,
        sortDirection: BlueskyContracts3.Tools.Ozone.Safelink.Request.QueryEvents.SortDirection? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Safelink.Reply.QueryEvents {
        try await self.contract.tools.ozone.safelink.queryEvents(
            BlueskyContracts3.Tools.Ozone.Safelink.Request.QueryEvents(cursor: cursor, limit: limit, urls: urls, patternType: patternType, sortDirection: sortDirection)
        )
    }

    public func queryRules(
        cursor: String? = nil,
        limit: Int64? = nil,
        urls: [String]? = nil,
        patternType: String? = nil,
        actions: [String]? = nil,
        reason: String? = nil,
        source: String? = nil,
        createdBy: Coder::Coder.Text<W3C.DID>? = nil,
        sortDirection: BlueskyContracts3.Tools.Ozone.Safelink.Request.QueryRules.SortDirection? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Safelink.Reply.QueryRules {
        try await self.contract.tools.ozone.safelink.queryRules(
            BlueskyContracts3.Tools.Ozone.Safelink.Request.QueryRules(
                cursor: cursor,
                limit: limit,
                urls: urls,
                patternType: patternType,
                actions: actions,
                reason: reason,
                source: source,
                createdBy: createdBy,
                sortDirection: sortDirection
            )
        )
    }

    public func removeRule(
        url: String,
        pattern: BlueskyContracts3.Tools.Ozone.Safelink.Request.RemoveRule.Pattern,
        source: String? = nil,
        comment: String? = nil,
        createdBy: Coder::Coder.Text<W3C.DID>? = nil
    ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneSafelinkDefsEvent {
        try await self.contract.tools.ozone.safelink.removeRule(
            BlueskyContracts3.Tools.Ozone.Safelink.Request.RemoveRule(url: url, pattern: pattern, source: source, comment: comment, createdBy: createdBy)
        )
    }

    public func syncSource(source: String, rules: [Bluesky.ToolsOzoneSafelinkSyncSourceSourceRule]) async throws(Bluesky.Failure) -> BlueskyContracts3.Tools.Ozone.Safelink.Reply.SyncSource {
        try await self.contract.tools.ozone.safelink.syncSource(BlueskyContracts3.Tools.Ozone.Safelink.Request.SyncSource(source: source, rules: rules))
    }

    public func updateRule(
        url: String,
        pattern: BlueskyContracts3.Tools.Ozone.Safelink.Request.UpdateRule.Pattern,
        action: BlueskyContracts3.Tools.Ozone.Safelink.Request.UpdateRule.Action,
        reason: BlueskyContracts3.Tools.Ozone.Safelink.Request.UpdateRule.Reason,
        source: String? = nil,
        comment: String? = nil,
        createdBy: Coder::Coder.Text<W3C.DID>? = nil
    ) async throws(Bluesky.Failure) -> Bluesky.ToolsOzoneSafelinkDefsEvent {
        try await self.contract.tools.ozone.safelink.updateRule(
            BlueskyContracts3.Tools.Ozone.Safelink.Request.UpdateRule(url: url, pattern: pattern, action: action, reason: reason, source: source, comment: comment, createdBy: createdBy)
        )
    }
}
