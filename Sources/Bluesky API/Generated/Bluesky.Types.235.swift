import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsLabelerPrefItem: Hashable, Sendable, JSON.Coded {
        public var did: String

        public init(did: String) {
            self.did = did
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedThreadgateMentionRule: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}
