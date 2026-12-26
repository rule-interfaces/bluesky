public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsSubscribedPostItem: Hashable, Sendable, JSON.Coded {
        public var actor: Coder::Coder.Text<W3C.DID>
        public var post: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var parent: Coder::Coder.Text<Bluesky.ATProtocol.URI>?

        public init(actor: Coder::Coder.Text<W3C.DID>, post: Coder::Coder.Text<Bluesky.ATProtocol.URI>, parent: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil) {
            self.actor = actor
            self.post = post
            self.parent = parent
        }
    }
}
