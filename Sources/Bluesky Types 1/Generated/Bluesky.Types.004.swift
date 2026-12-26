public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsSavedFeedsPrefV2: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyActorDefsSavedFeedsPrefV2.TypeValue
        public var items: [Bluesky.AppBskyActorDefsSavedFeed]

        public init(items: [Bluesky.AppBskyActorDefsSavedFeed]) {
            self.items = items
            self.type = .appBskyActorDefsSavedFeedsPrefV2
        }

        private init(type: Bluesky.AppBskyActorDefsSavedFeedsPrefV2.TypeValue, items: [Bluesky.AppBskyActorDefsSavedFeed]) {
            self.type = type
            self.items = items
        }
    }
}

extension Bluesky.AppBskyActorDefsSavedFeedsPrefV2.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyActorDefsSavedFeedsPrefV2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyActorDefsSavedFeedsPrefV2 = "app.bsky.actor.defs#savedFeedsPrefV2"
    }
}
