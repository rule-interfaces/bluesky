import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSpaceListSpacesSpaceView: Hashable, Sendable, JSON.Coded {
        public var space: String
        @Named("repoRev")
        public var repoRev: String?
        public var data: Bluesky.ComAtprotoSpaceListSpacesSpaceView.Data?
        @Named("spaceRev")
        public var spaceRev: String?

        public init(space: String, repoRev: String? = nil, data: Bluesky.ComAtprotoSpaceListSpacesSpaceView.Data? = nil, spaceRev: String? = nil) {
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
