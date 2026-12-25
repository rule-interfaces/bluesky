import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSpaceDefsRepoRemoved: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var repo: String
        @Named("spaceRev")
        public var spaceRev: String
        @Named("prevSpaceRev")
        public var prevSpaceRev: String?

        public init(type: String, repo: String, spaceRev: String, prevSpaceRev: String? = nil) {
            self.type = type
            self.repo = repo
            self.spaceRev = spaceRev
            self.prevSpaceRev = prevSpaceRev
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSpaceNotifySpaceUpdateSpaceDeleted: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}
