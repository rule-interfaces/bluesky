import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsInterestsPref: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var tags: [String]
        @Named("updatedAt")
        public var updatedAt: String?

        public init(type: String, tags: [String], updatedAt: String? = nil) {
            self.type = type
            self.tags = tags
            self.updatedAt = updatedAt
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsMutedWordsPref: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var items: [Bluesky.AppBskyActorDefsMutedWord]

        public init(type: String, items: [Bluesky.AppBskyActorDefsMutedWord]) {
            self.type = type
            self.items = items
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsHiddenPostsPref: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var items: [String]

        public init(type: String, items: [String]) {
            self.type = type
            self.items = items
        }
    }
}
