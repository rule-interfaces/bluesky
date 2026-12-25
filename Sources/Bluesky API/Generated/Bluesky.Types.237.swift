import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedThreadgateListRule: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var list: String

        public init(type: String, list: String) {
            self.type = type
            self.list = list
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedPostgateDisableRule: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}
