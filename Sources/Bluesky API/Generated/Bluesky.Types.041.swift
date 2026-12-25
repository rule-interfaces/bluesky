import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyGraphDefsNotFoundActor: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var actor: String
        @Named("notFound")
        public var notFound: Bool

        public init(type: String, actor: String, notFound: Bool) {
            self.type = type
            self.actor = actor
            self.notFound = notFound
        }
    }
}
