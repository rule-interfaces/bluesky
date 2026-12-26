public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyNotificationGetGroupedNotificationsFollowItem: Hashable, Sendable, JSON.Coded {
        public var actor: Coder::Coder.Text<W3C.DID>
        @Named("starterPack")
        public var starterPack: Coder::Coder.Text<Bluesky.ATProtocol.URI>?

        public init(actor: Coder::Coder.Text<W3C.DID>, starterPack: Coder::Coder.Text<Bluesky.ATProtocol.URI>? = nil) {
            self.actor = actor
            self.starterPack = starterPack
        }
    }
}
