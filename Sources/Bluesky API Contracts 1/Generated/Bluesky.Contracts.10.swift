public import Bluesky
public import Bluesky_Types
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import W3C_DID
import W3C_DID_Form
import W3C_DID_JSON

extension BlueskyContracts1.App.Bsky {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Notification: Notification.Interface, Sendable {
        public protocol Interface {
            func getGroupedNotifications(
                _ query: BlueskyContracts1.App.Bsky.Notification.Request.GetGroupedNotificationsQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Notification.Reply.GetGroupedNotifications
            func getPreferences() async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Notification.Reply.GetPreferences
            func getUnreadCount(
                _ query: BlueskyContracts1.App.Bsky.Notification.Request.GetUnreadCountQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Notification.Reply.GetUnreadCount
            func listActivitySubscriptions(
                _ query: BlueskyContracts1.App.Bsky.Notification.Request.ListActivitySubscriptionsQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Notification.Reply.ListActivitySubscriptions
            func listNotifications(
                _ query: BlueskyContracts1.App.Bsky.Notification.Request.ListNotificationsQuery
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Notification.Reply.ListNotifications
            func putActivitySubscription(
                _ request: BlueskyContracts1.App.Bsky.Notification.Request.PutActivitySubscription
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Notification.Reply.PutActivitySubscription
            func putPreferences(_ request: BlueskyContracts1.App.Bsky.Notification.Request.PutPreferences) async throws(Bluesky.Failure)
            func putPreferencesV2(
                _ request: BlueskyContracts1.App.Bsky.Notification.Request.PutPreferencesV2
            ) async throws(Bluesky.Failure) -> BlueskyContracts1.App.Bsky.Notification.Reply.PutPreferencesV2
            func registerPush(_ request: BlueskyContracts1.App.Bsky.Notification.Request.RegisterPush) async throws(Bluesky.Failure)
            func unregisterPush(_ request: BlueskyContracts1.App.Bsky.Notification.Request.UnregisterPush) async throws(Bluesky.Failure)
            func updateSeen(_ request: BlueskyContracts1.App.Bsky.Notification.Request.UpdateSeen) async throws(Bluesky.Failure)
        }
    }
}

extension BlueskyContracts1.App.Bsky.Notification: HTTP.Interface {}

extension BlueskyContracts1.App.Bsky.Notification.GetGroupedNotifications: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.notification.getGroupedNotifications"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Notification.Request.GetGroupedNotificationsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Notification.GetPreferences: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.notification.getPreferences"
    }
}

extension BlueskyContracts1.App.Bsky.Notification.GetUnreadCount: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.notification.getUnreadCount"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Notification.Request.GetUnreadCountQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Notification.ListActivitySubscriptions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.notification.listActivitySubscriptions"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Notification.Request.ListActivitySubscriptionsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Notification.ListNotifications: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "xrpc/app.bsky.notification.listNotifications"
        HTTP.Query.form(BlueskyContracts1.App.Bsky.Notification.Request.ListNotificationsQuery.self)
    }
}

extension BlueskyContracts1.App.Bsky.Notification.PutActivitySubscription: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.notification.putActivitySubscription"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Notification.Request.PutActivitySubscription.self)
    }
}

extension BlueskyContracts1.App.Bsky.Notification.PutPreferences: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.notification.putPreferences"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Notification.Request.PutPreferences.self)
    }
}

extension BlueskyContracts1.App.Bsky.Notification.PutPreferencesV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.notification.putPreferencesV2"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Notification.Request.PutPreferencesV2.self)
    }
}

extension BlueskyContracts1.App.Bsky.Notification.RegisterPush: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.notification.registerPush"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Notification.Request.RegisterPush.self)
    }
}

extension BlueskyContracts1.App.Bsky.Notification.UnregisterPush: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.notification.unregisterPush"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Notification.Request.UnregisterPush.self)
    }
}

extension BlueskyContracts1.App.Bsky.Notification.UpdateSeen: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "xrpc/app.bsky.notification.updateSeen"
        HTTP.Body.json(BlueskyContracts1.App.Bsky.Notification.Request.UpdateSeen.self)
    }
}

extension BlueskyContracts1.App.Bsky.Notification {
    public enum Request {}
}

extension BlueskyContracts1.App.Bsky.Notification.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetGroupedNotificationsQuery: Hashable, Sendable, Form.Coded {
        public var feed: String?
        public var limit: Int64?
        public var cursor: String?

        public init(feed: String? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.feed = feed
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Notification.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetUnreadCountQuery: Hashable, Sendable, Form.Coded {
        public var priority: Bool?
        @Named("seenAt")
        public var seenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(priority: Bool? = nil, seenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.priority = priority
            self.seenAt = seenAt
        }
    }
}

extension BlueskyContracts1.App.Bsky.Notification.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListActivitySubscriptionsQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Notification.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListNotificationsQuery: Hashable, Sendable, Form.Coded {
        public var reasons: [String]?
        public var limit: Int64?
        public var priority: Bool?
        public var cursor: String?
        @Named("seenAt")
        public var seenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(reasons: [String]? = nil, limit: Int64? = nil, priority: Bool? = nil, cursor: String? = nil, seenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.reasons = reasons
            self.limit = limit
            self.priority = priority
            self.cursor = cursor
            self.seenAt = seenAt
        }
    }
}

extension BlueskyContracts1.App.Bsky.Notification.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutActivitySubscription: Hashable, Sendable, JSON.Coded {
        public var subject: Coder::Coder.Text<W3C.DID>
        @Named("activitySubscription")
        public var activitySubscription: Bluesky.AppBskyNotificationDefsActivitySubscription

        public init(subject: Coder::Coder.Text<W3C.DID>, activitySubscription: Bluesky.AppBskyNotificationDefsActivitySubscription) {
            self.subject = subject
            self.activitySubscription = activitySubscription
        }
    }
}

extension BlueskyContracts1.App.Bsky.Notification.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutPreferences: Hashable, Sendable, JSON.Coded {
        public var priority: Bool

        public init(priority: Bool) {
            self.priority = priority
        }
    }
}

extension BlueskyContracts1.App.Bsky.Notification.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutPreferencesV2: Hashable, Sendable, JSON.Coded {
        public var chat: Bluesky.AppBskyNotificationDefsChatPreference?
        public var follow: Bluesky.AppBskyNotificationDefsFilterablePreference?
        public var like: Bluesky.AppBskyNotificationDefsFilterablePreference?
        @Named("likeViaRepost")
        public var likeViaRepost: Bluesky.AppBskyNotificationDefsFilterablePreference?
        public var mention: Bluesky.AppBskyNotificationDefsFilterablePreference?
        public var quote: Bluesky.AppBskyNotificationDefsFilterablePreference?
        public var reply: Bluesky.AppBskyNotificationDefsFilterablePreference?
        public var repost: Bluesky.AppBskyNotificationDefsFilterablePreference?
        @Named("repostViaRepost")
        public var repostViaRepost: Bluesky.AppBskyNotificationDefsFilterablePreference?
        @Named("starterpackJoined")
        public var starterpackJoined: Bluesky.AppBskyNotificationDefsPreference?
        @Named("subscribedPost")
        public var subscribedPost: Bluesky.AppBskyNotificationDefsPreference?
        public var unverified: Bluesky.AppBskyNotificationDefsPreference?
        public var verified: Bluesky.AppBskyNotificationDefsPreference?

        public init(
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
        ) {
            self.chat = chat
            self.follow = follow
            self.like = like
            self.likeViaRepost = likeViaRepost
            self.mention = mention
            self.quote = quote
            self.reply = reply
            self.repost = repost
            self.repostViaRepost = repostViaRepost
            self.starterpackJoined = starterpackJoined
            self.subscribedPost = subscribedPost
            self.unverified = unverified
            self.verified = verified
        }
    }
}

extension BlueskyContracts1.App.Bsky.Notification.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegisterPush: Hashable, Sendable, JSON.Coded {
        @Named("serviceDid")
        public var serviceDid: Coder::Coder.Text<W3C.DID>
        public var token: String
        public var platform: BlueskyContracts1.App.Bsky.Notification.Request.RegisterPush.Platform
        @Named("appId")
        public var appId: String
        @Named("ageRestricted")
        public var ageRestricted: Bool?

        public init(serviceDid: Coder::Coder.Text<W3C.DID>, token: String, platform: BlueskyContracts1.App.Bsky.Notification.Request.RegisterPush.Platform, appId: String, ageRestricted: Bool? = nil) {
            self.serviceDid = serviceDid
            self.token = token
            self.platform = platform
            self.appId = appId
            self.ageRestricted = ageRestricted
        }
    }
}

extension BlueskyContracts1.App.Bsky.Notification.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnregisterPush: Hashable, Sendable, JSON.Coded {
        @Named("serviceDid")
        public var serviceDid: Coder::Coder.Text<W3C.DID>
        public var token: String
        public var platform: BlueskyContracts1.App.Bsky.Notification.Request.UnregisterPush.Platform
        @Named("appId")
        public var appId: String

        public init(serviceDid: Coder::Coder.Text<W3C.DID>, token: String, platform: BlueskyContracts1.App.Bsky.Notification.Request.UnregisterPush.Platform, appId: String) {
            self.serviceDid = serviceDid
            self.token = token
            self.platform = platform
            self.appId = appId
        }
    }
}

extension BlueskyContracts1.App.Bsky.Notification.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSeen: Hashable, Sendable, JSON.Coded {
        @Named("seenAt")
        public var seenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(seenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.seenAt = seenAt
        }
    }
}

extension BlueskyContracts1.App.Bsky.Notification {
    public enum Reply {}
}

extension BlueskyContracts1.App.Bsky.Notification.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetGroupedNotifications: Hashable, Sendable, JSON.Coded {
        public var groups: [Bluesky.AppBskyNotificationGetGroupedNotificationsGroup]
        public var cursor: String?
        @Named("seenAt")
        public var seenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("relatedViews")
        public var relatedViews: [BlueskyContracts1.App.Bsky.Notification.Reply.GetGroupedNotifications.RelatedViews]?

        public init(
            groups: [Bluesky.AppBskyNotificationGetGroupedNotificationsGroup],
            cursor: String? = nil,
            seenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            relatedViews: [BlueskyContracts1.App.Bsky.Notification.Reply.GetGroupedNotifications.RelatedViews]? = nil
        ) {
            self.groups = groups
            self.cursor = cursor
            self.seenAt = seenAt
            self.relatedViews = relatedViews
        }
    }
}

extension BlueskyContracts1.App.Bsky.Notification.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPreferences: Hashable, Sendable, JSON.Coded {
        public var preferences: Bluesky.AppBskyNotificationDefsPreferences

        public init(preferences: Bluesky.AppBskyNotificationDefsPreferences) {
            self.preferences = preferences
        }
    }
}

extension BlueskyContracts1.App.Bsky.Notification.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUnreadCount: Hashable, Sendable, JSON.Coded {
        public var count: Int64

        public init(count: Int64) {
            self.count = count
        }
    }
}

extension BlueskyContracts1.App.Bsky.Notification.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListActivitySubscriptions: Hashable, Sendable, JSON.Coded {
        public var subscriptions: [Bluesky.AppBskyActorDefsProfileView]
        public var cursor: String?

        public init(subscriptions: [Bluesky.AppBskyActorDefsProfileView], cursor: String? = nil) {
            self.subscriptions = subscriptions
            self.cursor = cursor
        }
    }
}

extension BlueskyContracts1.App.Bsky.Notification.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListNotifications: Hashable, Sendable, JSON.Coded {
        public var notifications: [Bluesky.AppBskyNotificationListNotificationsNotification]
        public var cursor: String?
        public var priority: Bool?
        @Named("seenAt")
        public var seenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            notifications: [Bluesky.AppBskyNotificationListNotificationsNotification],
            cursor: String? = nil,
            priority: Bool? = nil,
            seenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.notifications = notifications
            self.cursor = cursor
            self.priority = priority
            self.seenAt = seenAt
        }
    }
}

extension BlueskyContracts1.App.Bsky.Notification.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutActivitySubscription: Hashable, Sendable, JSON.Coded {
        public var subject: Coder::Coder.Text<W3C.DID>
        @Named("activitySubscription")
        public var activitySubscription: Bluesky.AppBskyNotificationDefsActivitySubscription?

        public init(subject: Coder::Coder.Text<W3C.DID>, activitySubscription: Bluesky.AppBskyNotificationDefsActivitySubscription? = nil) {
            self.subject = subject
            self.activitySubscription = activitySubscription
        }
    }
}

extension BlueskyContracts1.App.Bsky.Notification.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutPreferencesV2: Hashable, Sendable, JSON.Coded {
        public var preferences: Bluesky.AppBskyNotificationDefsPreferences

        public init(preferences: Bluesky.AppBskyNotificationDefsPreferences) {
            self.preferences = preferences
        }
    }
}

extension BlueskyContracts1.App.Bsky.Notification.Reply.GetGroupedNotifications.RelatedViews {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["$type"] == .string("app.bsky.feed.defs#blockedPost") && json["blocked"] == .bool(true) {
                    return .appBskyFeedDefsBlockedPost(try Bluesky.AppBskyFeedDefsBlockedPost.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.feed.defs#notFoundPost") && json["notFound"] == .bool(true) {
                    return .appBskyFeedDefsNotFoundPost(try Bluesky.AppBskyFeedDefsNotFoundPost.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.feed.defs#generatorView") {
                    return .appBskyFeedDefsGeneratorViewMember(try Bluesky.AppBskyFeedDefsGeneratorViewMember.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.feed.defs#postView") {
                    return .appBskyFeedDefsPostViewMember(try Bluesky.AppBskyFeedDefsPostViewMember.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.graph.defs#starterPackViewBasic") {
                    return .appBskyGraphDefsStarterPackViewBasicMember(try Bluesky.AppBskyGraphDefsStarterPackViewBasicMember.coder.parse(json: json))
                }
                if json.isObject && json["$type"] == .string("app.bsky.actor.defs#profileViewBasic") {
                    return .appBskyActorDefsProfileViewBasicMember(try Bluesky.AppBskyActorDefsProfileViewBasicMember.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appBskyActorDefsProfileViewBasicMember(let value): try Bluesky.AppBskyActorDefsProfileViewBasicMember.coder.json(value)
                case .appBskyFeedDefsBlockedPost(let value): try Bluesky.AppBskyFeedDefsBlockedPost.coder.json(value)
                case .appBskyFeedDefsGeneratorViewMember(let value): try Bluesky.AppBskyFeedDefsGeneratorViewMember.coder.json(value)
                case .appBskyFeedDefsNotFoundPost(let value): try Bluesky.AppBskyFeedDefsNotFoundPost.coder.json(value)
                case .appBskyFeedDefsPostViewMember(let value): try Bluesky.AppBskyFeedDefsPostViewMember.coder.json(value)
                case .appBskyGraphDefsStarterPackViewBasicMember(let value): try Bluesky.AppBskyGraphDefsStarterPackViewBasicMember.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BlueskyContracts1.App.Bsky.Notification.Reply.GetGroupedNotifications {
    public enum RelatedViews: Hashable, Sendable, JSON.Coded {
        indirect case appBskyActorDefsProfileViewBasicMember(Bluesky.AppBskyActorDefsProfileViewBasicMember)
        indirect case appBskyFeedDefsBlockedPost(Bluesky.AppBskyFeedDefsBlockedPost)
        indirect case appBskyFeedDefsGeneratorViewMember(Bluesky.AppBskyFeedDefsGeneratorViewMember)
        indirect case appBskyFeedDefsNotFoundPost(Bluesky.AppBskyFeedDefsNotFoundPost)
        indirect case appBskyFeedDefsPostViewMember(Bluesky.AppBskyFeedDefsPostViewMember)
        indirect case appBskyGraphDefsStarterPackViewBasicMember(Bluesky.AppBskyGraphDefsStarterPackViewBasicMember)
        case other(JSON)
    }
}

extension BlueskyContracts1.App.Bsky.Notification.Request.RegisterPush.Platform {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ios": .ios
            case "android": .android
            case "web": .web
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ios: "ios"
        case .android: "android"
        case .web: "web"
        case .other(let value): value
        }
    }
}

extension BlueskyContracts1.App.Bsky.Notification.Request.RegisterPush {
    public enum Platform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ios
        case android
        case web
        case other(String)
    }
}

extension BlueskyContracts1.App.Bsky.Notification.Request.UnregisterPush.Platform {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ios": .ios
            case "android": .android
            case "web": .web
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ios: "ios"
        case .android: "android"
        case .web: "web"
        case .other(let value): value
        }
    }
}

extension BlueskyContracts1.App.Bsky.Notification.Request.UnregisterPush {
    public enum Platform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ios
        case android
        case web
        case other(String)
    }
}
