import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSpaceDefsCommit: Hashable, Sendable, JSON.Coded {
        public var ver: Int64
        public var repo: String
        public var space: String
        public var rev: String
        public var data: Bluesky.ComAtprotoSpaceDefsCommit.Data

        public init(ver: Int64, repo: String, space: String, rev: String, data: Bluesky.ComAtprotoSpaceDefsCommit.Data) {
            self.ver = ver
            self.repo = repo
            self.space = space
            self.rev = rev
            self.data = data
        }
    }
}

extension Bluesky.ComAtprotoSpaceDefsCommit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("$bytes")
        public var bytes: IETF.RFC.`4648`.Base64.Bytes

        public init(bytes: IETF.RFC.`4648`.Base64.Bytes) {
            self.bytes = bytes
        }
    }
}
