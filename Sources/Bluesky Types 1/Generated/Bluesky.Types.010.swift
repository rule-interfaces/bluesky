public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsMutedWordsPref: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyActorDefsMutedWordsPref.TypeValue
        public var items: [Bluesky.AppBskyActorDefsMutedWord]

        public init(items: [Bluesky.AppBskyActorDefsMutedWord]) {
            self.items = items
            self.type = .appBskyActorDefsMutedWordsPref
        }

        private init(type: Bluesky.AppBskyActorDefsMutedWordsPref.TypeValue, items: [Bluesky.AppBskyActorDefsMutedWord]) {
            self.type = type
            self.items = items
        }
    }
}

extension Bluesky.AppBskyActorDefsMutedWordsPref.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyActorDefsMutedWordsPref {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyActorDefsMutedWordsPref = "app.bsky.actor.defs#mutedWordsPref"
    }
}
