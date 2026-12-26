public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationListNotificationsNotification: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        public var author: Bluesky.AppBskyActorDefsProfileView
        public var reason: Bluesky.AppBskyNotificationListNotificationsNotification.Reason
        public var record: JSON
        @Named("isRead")
        public var isRead: Bool
        @Named("indexedAt")
        public var indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("reasonSubject")
        public var reasonSubject: Coder::Coder.Text<Bluesky.ATProtocol.URI>?
        @Named("starterPack")
        public var starterPack: Bluesky.AppBskyGraphDefsStarterPackViewBasic?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?

        public init(
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            author: Bluesky.AppBskyActorDefsProfileView,
            reason: Bluesky.AppBskyNotificationListNotificationsNotification.Reason,
            record: JSON,
            isRead: Bool,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            reasonSubject: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil,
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

extension Bluesky.AppBskyNotificationListNotificationsNotification.Reason {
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

    public var rawValue: String { description }

    public var description: String {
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

extension Bluesky.AppBskyNotificationListNotificationsNotification {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
    }
}
