public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationDefsPreferences: Hashable, Sendable, JSON.Coded {
        public var chat: Bluesky.AppBskyNotificationDefsChatPreference
        public var follow: Bluesky.AppBskyNotificationDefsFilterablePreference
        public var like: Bluesky.AppBskyNotificationDefsFilterablePreference
        @Named("likeViaRepost")
        public var likeViaRepost: Bluesky.AppBskyNotificationDefsFilterablePreference
        public var mention: Bluesky.AppBskyNotificationDefsFilterablePreference
        public var quote: Bluesky.AppBskyNotificationDefsFilterablePreference
        public var reply: Bluesky.AppBskyNotificationDefsFilterablePreference
        public var repost: Bluesky.AppBskyNotificationDefsFilterablePreference
        @Named("repostViaRepost")
        public var repostViaRepost: Bluesky.AppBskyNotificationDefsFilterablePreference
        @Named("starterpackJoined")
        public var starterpackJoined: Bluesky.AppBskyNotificationDefsPreference
        @Named("subscribedPost")
        public var subscribedPost: Bluesky.AppBskyNotificationDefsPreference
        public var unverified: Bluesky.AppBskyNotificationDefsPreference
        public var verified: Bluesky.AppBskyNotificationDefsPreference

        public init(
            chat: Bluesky.AppBskyNotificationDefsChatPreference,
            follow: Bluesky.AppBskyNotificationDefsFilterablePreference,
            like: Bluesky.AppBskyNotificationDefsFilterablePreference,
            likeViaRepost: Bluesky.AppBskyNotificationDefsFilterablePreference,
            mention: Bluesky.AppBskyNotificationDefsFilterablePreference,
            quote: Bluesky.AppBskyNotificationDefsFilterablePreference,
            reply: Bluesky.AppBskyNotificationDefsFilterablePreference,
            repost: Bluesky.AppBskyNotificationDefsFilterablePreference,
            repostViaRepost: Bluesky.AppBskyNotificationDefsFilterablePreference,
            starterpackJoined: Bluesky.AppBskyNotificationDefsPreference,
            subscribedPost: Bluesky.AppBskyNotificationDefsPreference,
            unverified: Bluesky.AppBskyNotificationDefsPreference,
            verified: Bluesky.AppBskyNotificationDefsPreference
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
