public import Bluesky
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsSavedFeed: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Bluesky.AppBskyActorDefsSavedFeed.TypeValue
        public var value: String
        public var pinned: Bool

        public init(id: String, type: Bluesky.AppBskyActorDefsSavedFeed.TypeValue, value: String, pinned: Bool) {
            self.id = id
            self.type = type
            self.value = value
            self.pinned = pinned
        }
    }
}

extension Bluesky.AppBskyActorDefsSavedFeed.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "feed": .feed
            case "list": .list
            case "timeline": .timeline
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .feed: "feed"
        case .list: "list"
        case .timeline: "timeline"
        case .other(let value): value
        }
    }
}

extension Bluesky.AppBskyActorDefsSavedFeed {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case feed
        case list
        case timeline
        case other(String)
    }
}
