import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsLabelersPref: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var labelers: [Bluesky.AppBskyActorDefsLabelerPrefItem]

        public init(type: String, labelers: [Bluesky.AppBskyActorDefsLabelerPrefItem]) {
            self.type = type
            self.labelers = labelers
        }
    }
}
