public import Bluesky
public import Bluesky_API_Contracts_1
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
public import IETF_RFC_3339
public import W3C_DID

extension Bluesky.Path.App.Bsky {
    public struct Notification: Sendable {
        package let contract: BlueskyContracts.API
    }
}

extension Bluesky.Path.App.Bsky {
    public var notification: Bluesky.Path.App.Bsky.Notification { .init(contract: contract) }
}

extension Bluesky.Path.App.Bsky.Notification {
    public func getGroupedNotifications(
        feed: String? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Notification.Reply.GetGroupedNotifications {
        try await self.contract.app.bsky.notification.getGroupedNotifications(BlueskyContracts1.App.Bsky.Notification.Request.GetGroupedNotificationsQuery(feed: feed, limit: limit, cursor: cursor))
    }

    public func getPreferences() async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Notification.Reply.GetPreferences { try await self.contract.app.bsky.notification.getPreferences() }

    public func getUnreadCount(
        priority: Bool? = nil,
        seenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Notification.Reply.GetUnreadCount {
        try await self.contract.app.bsky.notification.getUnreadCount(BlueskyContracts1.App.Bsky.Notification.Request.GetUnreadCountQuery(priority: priority, seenAt: seenAt))
    }

    public func listActivitySubscriptions(limit: Int64? = nil, cursor: String? = nil) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Notification.Reply.ListActivitySubscriptions {
        try await self.contract.app.bsky.notification.listActivitySubscriptions(BlueskyContracts1.App.Bsky.Notification.Request.ListActivitySubscriptionsQuery(limit: limit, cursor: cursor))
    }

    public func listNotifications(
        reasons: [String]? = nil,
        limit: Int64? = nil,
        priority: Bool? = nil,
        cursor: String? = nil,
        seenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Notification.Reply.ListNotifications {
        try await self.contract.app.bsky.notification.listNotifications(
            BlueskyContracts1.App.Bsky.Notification.Request.ListNotificationsQuery(reasons: reasons, limit: limit, priority: priority, cursor: cursor, seenAt: seenAt)
        )
    }

    public func putActivitySubscription(
        subject: Coder::Coder.Text<W3C.DID>,
        activitySubscription: Bluesky.AppBskyNotificationDefsActivitySubscription
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Notification.Reply.PutActivitySubscription {
        try await self.contract.app.bsky.notification.putActivitySubscription(
            BlueskyContracts1.App.Bsky.Notification.Request.PutActivitySubscription(subject: subject, activitySubscription: activitySubscription)
        )
    }

    public func putPreferences(priority: Bool) async throws(Bluesky.Failure) {
        try await self.contract.app.bsky.notification.putPreferences(BlueskyContracts1.App.Bsky.Notification.Request.PutPreferences(priority: priority))
    }

    public func putPreferencesV2(
        chat: Bluesky.AppBskyNotificationDefsChatPreference? = nil,
        follow: Bluesky.AppBskyNotificationDefsFilterablePreference? = nil,
        like: Bluesky.AppBskyNotificationDefsFilterablePreference? = nil,
        likeViaRepost: Bluesky.AppBskyNotificationDefsFilterablePreference? = nil,
        mention: Bluesky.AppBskyNotificationDefsFilterablePreference? = nil,
        quote: Bluesky.AppBskyNotificationDefsFilterablePreference? = nil,
        reply: Bluesky.AppBskyNotificationDefsFilterablePreference? = nil,
        repost: Bluesky.AppBskyNotificationDefsFilterablePreference? = nil,
        repostViaRepost: Bluesky.AppBskyNotificationDefsFilterablePreference? = nil,
        starterpackJoined: Bluesky.AppBskyNotificationDefsPreference? = nil,
        subscribedPost: Bluesky.AppBskyNotificationDefsPreference? = nil,
        unverified: Bluesky.AppBskyNotificationDefsPreference? = nil,
        verified: Bluesky.AppBskyNotificationDefsPreference? = nil
    ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Notification.Reply.PutPreferencesV2 {
        try await self.contract.app.bsky.notification.putPreferencesV2(
            BlueskyContracts1.App.Bsky.Notification.Request.PutPreferencesV2(
                chat: chat,
                follow: follow,
                like: like,
                likeViaRepost: likeViaRepost,
                mention: mention,
                quote: quote,
                reply: reply,
                repost: repost,
                repostViaRepost: repostViaRepost,
                starterpackJoined: starterpackJoined,
                subscribedPost: subscribedPost,
                unverified: unverified,
                verified: verified
            )
        )
    }

    public func registerPush(
        serviceDid: Coder::Coder.Text<W3C.DID>,
        token: String,
        platform: BlueskyContracts1.App.Bsky.Notification.Request.RegisterPush.Platform,
        appId: String,
        ageRestricted: Bool? = nil
    ) async throws(Bluesky.Failure) {
        try await self.contract.app.bsky.notification.registerPush(
            BlueskyContracts1.App.Bsky.Notification.Request.RegisterPush(serviceDid: serviceDid, token: token, platform: platform, appId: appId, ageRestricted: ageRestricted)
        )
    }

    public func unregisterPush(
        serviceDid: Coder::Coder.Text<W3C.DID>,
        token: String,
        platform: BlueskyContracts1.App.Bsky.Notification.Request.UnregisterPush.Platform,
        appId: String
    ) async throws(Bluesky.Failure) {
        try await self.contract.app.bsky.notification.unregisterPush(
            BlueskyContracts1.App.Bsky.Notification.Request.UnregisterPush(serviceDid: serviceDid, token: token, platform: platform, appId: appId)
        )
    }

    public func updateSeen(seenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) async throws(Bluesky.Failure) {
        try await self.contract.app.bsky.notification.updateSeen(BlueskyContracts1.App.Bsky.Notification.Request.UpdateSeen(seenAt: seenAt))
    }
}
