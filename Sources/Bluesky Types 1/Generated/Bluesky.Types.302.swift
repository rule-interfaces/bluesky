public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsMultiPostRepostViaRepostItem: Hashable, Sendable, JSON.Coded {
        public var post: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        @Named("viaRepost")
        public var viaRepost: Coder::Coder.Text<Bluesky.ATProtocol.URI>

        public init(post: Coder::Coder.Text<Bluesky.ATProtocol.URI>, viaRepost: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.post = post
            self.viaRepost = viaRepost
        }
    }
}
