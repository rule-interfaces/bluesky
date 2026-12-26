public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyGraphDefsListItemView: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public var subject: Bluesky.AppBskyActorDefsProfileView
        @Named("subjectOptedOut")
        public var subjectOptedOut: Bool?

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, subject: Bluesky.AppBskyActorDefsProfileView, subjectOptedOut: Bool? = nil) {
            self.uri = uri
            self.subject = subject
            self.subjectOptedOut = subjectOptedOut
        }
    }
}
