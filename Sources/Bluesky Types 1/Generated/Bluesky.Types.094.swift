public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSpaceListSpacesSpaceView: Hashable, Sendable, JSON.Coded {
        public var space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>
        @Named("repoRev")
        public var repoRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>?
        public var data: Bluesky.ComAtprotoSpaceListSpacesSpaceView.Data?
        @Named("spaceRev")
        public var spaceRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>?

        public init(
            space: Coder::Coder.Text<Bluesky.ATProtocol.Space.Reference>,
            repoRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>? = nil,
            data: Bluesky.ComAtprotoSpaceListSpacesSpaceView.Data? = nil,
            spaceRev: Coder::Coder.Text<Bluesky.ATProtocol.TID>? = nil
        ) {
            self.space = space
            self.repoRev = repoRev
            self.data = data
            self.spaceRev = spaceRev
        }
    }
}

extension Bluesky.ComAtprotoSpaceListSpacesSpaceView {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("$bytes")
        public var bytes: IETF.RFC.`4648`.Base64.Bytes

        public init(bytes: IETF.RFC.`4648`.Base64.Bytes) {
            self.bytes = bytes
        }
    }
}
