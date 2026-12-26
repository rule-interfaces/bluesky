import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsGroup: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("isRead")
        public var isRead: Bool
        @Named("indexedAt")
        public var indexedAt: String
        public var count: Int64
        public var kind: Bluesky.AppBskyNotificationGetGroupedNotificationsGroup.Kind

        public init(id: String, isRead: Bool, indexedAt: String, count: Int64, kind: Bluesky.AppBskyNotificationGetGroupedNotificationsGroup.Kind) {
            self.id = id
            self.isRead = isRead
            self.indexedAt = indexedAt
            self.count = count
            self.kind = kind
        }
    }
}

extension Bluesky.AppBskyNotificationGetGroupedNotificationsGroup {
    public enum Kind: Hashable, Sendable, JSON.Coded {
        indirect case appBskyNotificationGetGroupedNotificationsLikeGroup(Bluesky.AppBskyNotificationGetGroupedNotificationsLikeGroup)
        indirect case appBskyNotificationGetGroupedNotificationsMultiPostLikeGroup(Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostLikeGroup)
        indirect case appBskyNotificationGetGroupedNotificationsMultiPostRepostGroup(Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostRepostGroup)
        indirect case appBskyNotificationGetGroupedNotificationsMultiPostLikeViaRepostGroup(Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostLikeViaRepostGroup)
        indirect case appBskyNotificationGetGroupedNotificationsMultiPostRepostViaRepostGroup(Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostRepostViaRepostGroup)
        indirect case appBskyNotificationGetGroupedNotificationsRepostGroup(Bluesky.AppBskyNotificationGetGroupedNotificationsRepostGroup)
        indirect case appBskyNotificationGetGroupedNotificationsLikeViaRepostGroup(Bluesky.AppBskyNotificationGetGroupedNotificationsLikeViaRepostGroup)
        indirect case appBskyNotificationGetGroupedNotificationsRepostViaRepostGroup(Bluesky.AppBskyNotificationGetGroupedNotificationsRepostViaRepostGroup)
        indirect case appBskyNotificationGetGroupedNotificationsFollowGroup(Bluesky.AppBskyNotificationGetGroupedNotificationsFollowGroup)
        indirect case appBskyNotificationGetGroupedNotificationsSubscribedPostGroup(Bluesky.AppBskyNotificationGetGroupedNotificationsSubscribedPostGroup)
        indirect case appBskyNotificationGetGroupedNotificationsGeneratorLikeGroup(Bluesky.AppBskyNotificationGetGroupedNotificationsGeneratorLikeGroup)
        indirect case appBskyNotificationGetGroupedNotificationsReplyNotification(Bluesky.AppBskyNotificationGetGroupedNotificationsReplyNotification)
        indirect case appBskyNotificationGetGroupedNotificationsQuoteNotification(Bluesky.AppBskyNotificationGetGroupedNotificationsQuoteNotification)
        indirect case appBskyNotificationGetGroupedNotificationsMentionNotification(Bluesky.AppBskyNotificationGetGroupedNotificationsMentionNotification)
        indirect case appBskyNotificationGetGroupedNotificationsFollowBackNotification(Bluesky.AppBskyNotificationGetGroupedNotificationsFollowBackNotification)
        indirect case appBskyNotificationGetGroupedNotificationsVerifiedNotification(Bluesky.AppBskyNotificationGetGroupedNotificationsVerifiedNotification)
        indirect case appBskyNotificationGetGroupedNotificationsUnverifiedNotification(Bluesky.AppBskyNotificationGetGroupedNotificationsUnverifiedNotification)
        indirect case appBskyNotificationGetGroupedNotificationsStarterPackJoinedNotification(Bluesky.AppBskyNotificationGetGroupedNotificationsStarterPackJoinedNotification)
        indirect case appBskyNotificationGetGroupedNotificationsContactMatchNotification(Bluesky.AppBskyNotificationGetGroupedNotificationsContactMatchNotification)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("app.bsky.notification.getGroupedNotifications#likeViaRepostGroup") {
                        return .appBskyNotificationGetGroupedNotificationsLikeViaRepostGroup(try Bluesky.AppBskyNotificationGetGroupedNotificationsLikeViaRepostGroup.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.notification.getGroupedNotifications#repostViaRepostGroup") {
                        return .appBskyNotificationGetGroupedNotificationsRepostViaRepostGroup(try Bluesky.AppBskyNotificationGetGroupedNotificationsRepostViaRepostGroup.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.notification.getGroupedNotifications#likeGroup") {
                        return .appBskyNotificationGetGroupedNotificationsLikeGroup(try Bluesky.AppBskyNotificationGetGroupedNotificationsLikeGroup.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.notification.getGroupedNotifications#multiPostLikeGroup") {
                        return .appBskyNotificationGetGroupedNotificationsMultiPostLikeGroup(try Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostLikeGroup.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.notification.getGroupedNotifications#multiPostRepostGroup") {
                        return .appBskyNotificationGetGroupedNotificationsMultiPostRepostGroup(try Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostRepostGroup.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.notification.getGroupedNotifications#multiPostLikeViaRepostGroup") {
                        return .appBskyNotificationGetGroupedNotificationsMultiPostLikeViaRepostGroup(
                            try Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostLikeViaRepostGroup.coder.parse(json: json)
                        )
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.notification.getGroupedNotifications#multiPostRepostViaRepostGroup") {
                        return .appBskyNotificationGetGroupedNotificationsMultiPostRepostViaRepostGroup(
                            try Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostRepostViaRepostGroup.coder.parse(json: json)
                        )
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.notification.getGroupedNotifications#repostGroup") {
                        return .appBskyNotificationGetGroupedNotificationsRepostGroup(try Bluesky.AppBskyNotificationGetGroupedNotificationsRepostGroup.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.notification.getGroupedNotifications#generatorLikeGroup") {
                        return .appBskyNotificationGetGroupedNotificationsGeneratorLikeGroup(try Bluesky.AppBskyNotificationGetGroupedNotificationsGeneratorLikeGroup.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.notification.getGroupedNotifications#replyNotification") {
                        return .appBskyNotificationGetGroupedNotificationsReplyNotification(try Bluesky.AppBskyNotificationGetGroupedNotificationsReplyNotification.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.notification.getGroupedNotifications#starterPackJoinedNotification") {
                        return .appBskyNotificationGetGroupedNotificationsStarterPackJoinedNotification(
                            try Bluesky.AppBskyNotificationGetGroupedNotificationsStarterPackJoinedNotification.coder.parse(json: json)
                        )
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.notification.getGroupedNotifications#followGroup") {
                        return .appBskyNotificationGetGroupedNotificationsFollowGroup(try Bluesky.AppBskyNotificationGetGroupedNotificationsFollowGroup.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.notification.getGroupedNotifications#subscribedPostGroup") {
                        return .appBskyNotificationGetGroupedNotificationsSubscribedPostGroup(try Bluesky.AppBskyNotificationGetGroupedNotificationsSubscribedPostGroup.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.notification.getGroupedNotifications#quoteNotification") {
                        return .appBskyNotificationGetGroupedNotificationsQuoteNotification(try Bluesky.AppBskyNotificationGetGroupedNotificationsQuoteNotification.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.notification.getGroupedNotifications#mentionNotification") {
                        return .appBskyNotificationGetGroupedNotificationsMentionNotification(try Bluesky.AppBskyNotificationGetGroupedNotificationsMentionNotification.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.notification.getGroupedNotifications#followBackNotification") {
                        return .appBskyNotificationGetGroupedNotificationsFollowBackNotification(try Bluesky.AppBskyNotificationGetGroupedNotificationsFollowBackNotification.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.notification.getGroupedNotifications#verifiedNotification") {
                        return .appBskyNotificationGetGroupedNotificationsVerifiedNotification(try Bluesky.AppBskyNotificationGetGroupedNotificationsVerifiedNotification.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.notification.getGroupedNotifications#unverifiedNotification") {
                        return .appBskyNotificationGetGroupedNotificationsUnverifiedNotification(try Bluesky.AppBskyNotificationGetGroupedNotificationsUnverifiedNotification.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("app.bsky.notification.getGroupedNotifications#contactMatchNotification") {
                        return .appBskyNotificationGetGroupedNotificationsContactMatchNotification(
                            try Bluesky.AppBskyNotificationGetGroupedNotificationsContactMatchNotification.coder.parse(json: json)
                        )
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .appBskyNotificationGetGroupedNotificationsLikeGroup(let value): try Bluesky.AppBskyNotificationGetGroupedNotificationsLikeGroup.coder.json(value)
                    case .appBskyNotificationGetGroupedNotificationsMultiPostLikeGroup(let value): try Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostLikeGroup.coder.json(value)
                    case .appBskyNotificationGetGroupedNotificationsMultiPostRepostGroup(let value): try Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostRepostGroup.coder.json(value)

                    case .appBskyNotificationGetGroupedNotificationsMultiPostLikeViaRepostGroup(let value):
                        try Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostLikeViaRepostGroup.coder.json(value)

                    case .appBskyNotificationGetGroupedNotificationsMultiPostRepostViaRepostGroup(let value):
                        try Bluesky.AppBskyNotificationGetGroupedNotificationsMultiPostRepostViaRepostGroup.coder.json(value)

                    case .appBskyNotificationGetGroupedNotificationsRepostGroup(let value): try Bluesky.AppBskyNotificationGetGroupedNotificationsRepostGroup.coder.json(value)
                    case .appBskyNotificationGetGroupedNotificationsLikeViaRepostGroup(let value): try Bluesky.AppBskyNotificationGetGroupedNotificationsLikeViaRepostGroup.coder.json(value)
                    case .appBskyNotificationGetGroupedNotificationsRepostViaRepostGroup(let value): try Bluesky.AppBskyNotificationGetGroupedNotificationsRepostViaRepostGroup.coder.json(value)
                    case .appBskyNotificationGetGroupedNotificationsFollowGroup(let value): try Bluesky.AppBskyNotificationGetGroupedNotificationsFollowGroup.coder.json(value)
                    case .appBskyNotificationGetGroupedNotificationsSubscribedPostGroup(let value): try Bluesky.AppBskyNotificationGetGroupedNotificationsSubscribedPostGroup.coder.json(value)
                    case .appBskyNotificationGetGroupedNotificationsGeneratorLikeGroup(let value): try Bluesky.AppBskyNotificationGetGroupedNotificationsGeneratorLikeGroup.coder.json(value)
                    case .appBskyNotificationGetGroupedNotificationsReplyNotification(let value): try Bluesky.AppBskyNotificationGetGroupedNotificationsReplyNotification.coder.json(value)
                    case .appBskyNotificationGetGroupedNotificationsQuoteNotification(let value): try Bluesky.AppBskyNotificationGetGroupedNotificationsQuoteNotification.coder.json(value)
                    case .appBskyNotificationGetGroupedNotificationsMentionNotification(let value): try Bluesky.AppBskyNotificationGetGroupedNotificationsMentionNotification.coder.json(value)
                    case .appBskyNotificationGetGroupedNotificationsFollowBackNotification(let value): try Bluesky.AppBskyNotificationGetGroupedNotificationsFollowBackNotification.coder.json(value)
                    case .appBskyNotificationGetGroupedNotificationsVerifiedNotification(let value): try Bluesky.AppBskyNotificationGetGroupedNotificationsVerifiedNotification.coder.json(value)
                    case .appBskyNotificationGetGroupedNotificationsUnverifiedNotification(let value): try Bluesky.AppBskyNotificationGetGroupedNotificationsUnverifiedNotification.coder.json(value)

                    case .appBskyNotificationGetGroupedNotificationsStarterPackJoinedNotification(let value):
                        try Bluesky.AppBskyNotificationGetGroupedNotificationsStarterPackJoinedNotification.coder.json(value)

                    case .appBskyNotificationGetGroupedNotificationsContactMatchNotification(let value):
                        try Bluesky.AppBskyNotificationGetGroupedNotificationsContactMatchNotification.coder.json(value)

                    case .other(let value): value
                    }
                }
            )
        }
    }
}
