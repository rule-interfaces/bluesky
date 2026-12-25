public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoLexiconSchema: Hashable, Sendable, JSON.Coded {
        public var lexicon: Int64

        public init(lexicon: Int64) {
            self.lexicon = lexicon
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoMemberspaceDefsMember: Hashable, Sendable, JSON.Coded {
        public var did: String
        public var read: Bool
        public var write: Bool

        public init(did: String, read: Bool, write: Bool) {
            self.did = did
            self.read = read
            self.write = write
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoModerationCreateReportModTool: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var meta: JSON?

        public init(name: String, meta: JSON? = nil) {
            self.name = name
            self.meta = meta
        }
    }
}
