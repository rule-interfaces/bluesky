public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsProfileLinkView: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var title: String?
        public var icon: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var labels: [Bluesky.ComAtprotoLabelDefsLabel]?

        public init(
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            title: String? = nil,
            icon: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            labels: [Bluesky.ComAtprotoLabelDefsLabel]? = nil
        ) {
            self.uri = uri
            self.cid = cid
            self.url = url
            self.title = title
            self.icon = icon
            self.labels = labels
        }
    }
}
