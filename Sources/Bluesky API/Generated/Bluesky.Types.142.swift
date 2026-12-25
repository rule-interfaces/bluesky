import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSpaceDefsRepoWrite: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var repo: String
        @Named("repoRev")
        public var repoRev: String
        public var data: Bluesky.ComAtprotoSpaceDefsRepoWrite.Data
        @Named("spaceRev")
        public var spaceRev: String
        @Named("prevSpaceRev")
        public var prevSpaceRev: String?

        public init(type: String, repo: String, repoRev: String, data: Bluesky.ComAtprotoSpaceDefsRepoWrite.Data, spaceRev: String, prevSpaceRev: String? = nil) {
            self.type = type
            self.repo = repo
            self.repoRev = repoRev
            self.data = data
            self.spaceRev = spaceRev
            self.prevSpaceRev = prevSpaceRev
        }
    }
}

extension Bluesky.ComAtprotoSpaceDefsRepoWrite {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("$bytes")
        public var bytes: IETF.RFC.`4648`.Base64.Bytes

        public init(bytes: IETF.RFC.`4648`.Base64.Bytes) {
            self.bytes = bytes
        }
    }
}
