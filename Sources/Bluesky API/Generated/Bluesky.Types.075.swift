public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedDefsSkeletonSearchPost: Hashable, Sendable, JSON.Coded {
        public var uri: String

        public init(uri: String) {
            self.uri = uri
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedDefsSkeletonSearchStarterPack: Hashable, Sendable, JSON.Coded {
        public var uri: String

        public init(uri: String) {
            self.uri = uri
        }
    }
}
