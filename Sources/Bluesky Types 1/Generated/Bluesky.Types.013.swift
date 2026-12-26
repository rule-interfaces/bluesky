public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsLabelersPref: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyActorDefsLabelersPref.TypeValue
        public var labelers: [Bluesky.AppBskyActorDefsLabelerPrefItem]

        public init(labelers: [Bluesky.AppBskyActorDefsLabelerPrefItem]) {
            self.labelers = labelers
            self.type = .appBskyActorDefsLabelersPref
        }

        private init(type: Bluesky.AppBskyActorDefsLabelersPref.TypeValue, labelers: [Bluesky.AppBskyActorDefsLabelerPrefItem]) {
            self.type = type
            self.labelers = labelers
        }
    }
}

extension Bluesky.AppBskyActorDefsLabelersPref.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyActorDefsLabelersPref {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyActorDefsLabelersPref = "app.bsky.actor.defs#labelersPref"
    }
}
