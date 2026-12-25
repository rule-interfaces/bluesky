import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationListNotificationsNotification: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var cid: String
        public var author: Bluesky.AppBskyActorDefsProfileView
        public var reason: Bluesky.AppBskyNotificationListNotificationsNotification.Reason
        public var record: JSON
        @Named("isRead")
        public var isRead: Bool
        @Named("indexedAt")
        public var indexedAt: String
        @Named("reasonSubject")
        public var reasonSubject: String?
        @Named("starterPack")
        public var starterPack: Bluesky.AppBskyGraphDefsStarterPackViewBasic?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?

        public init(
            uri: String,
            cid: String,
            author: Bluesky.AppBskyActorDefsProfileView,
            reason: Bluesky.AppBskyNotificationListNotificationsNotification.Reason,
            record: JSON,
            isRead: Bool,
            indexedAt: String,
            reasonSubject: String? = nil,
            starterPack: Bluesky.AppBskyGraphDefsStarterPackViewBasic? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil
        ) {
            self.uri = uri
            self.cid = cid
            self.author = author
            self.reason = reason
            self.record = record
            self.isRead = isRead
            self.indexedAt = indexedAt
            self.reasonSubject = reasonSubject
            self.starterPack = starterPack
            self.labels = labels
        }
    }
}

extension Bluesky.AppBskyNotificationListNotificationsNotification {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case like
        case repost
        case follow
        case mention
        case reply
        case quote
        case starterpackJoined
        case verified
        case unverified
        case likeViaRepost
        case repostViaRepost
        case subscribedPost
        case contactMatch
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "like": .like
                case "repost": .repost
                case "follow": .follow
                case "mention": .mention
                case "reply": .reply
                case "quote": .quote
                case "starterpack-joined": .starterpackJoined
                case "verified": .verified
                case "unverified": .unverified
                case "like-via-repost": .likeViaRepost
                case "repost-via-repost": .repostViaRepost
                case "subscribed-post": .subscribedPost
                case "contact-match": .contactMatch
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .like: "like"
            case .repost: "repost"
            case .follow: "follow"
            case .mention: "mention"
            case .reply: "reply"
            case .quote: "quote"
            case .starterpackJoined: "starterpack-joined"
            case .verified: "verified"
            case .unverified: "unverified"
            case .likeViaRepost: "like-via-repost"
            case .repostViaRepost: "repost-via-repost"
            case .subscribedPost: "subscribed-post"
            case .contactMatch: "contact-match"
            case .other(let value): value
            }
        }
    }
}
