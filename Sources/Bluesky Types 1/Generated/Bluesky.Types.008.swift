public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsThreadViewPref: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyActorDefsThreadViewPref.TypeValue
        public var sort: Bluesky.AppBskyActorDefsThreadViewPref.Sort?

        public init(sort: Bluesky.AppBskyActorDefsThreadViewPref.Sort? = nil) {
            self.sort = sort
            self.type = .appBskyActorDefsThreadViewPref
        }

        private init(type: Bluesky.AppBskyActorDefsThreadViewPref.TypeValue, sort: Bluesky.AppBskyActorDefsThreadViewPref.Sort?) {
            self.type = type
            self.sort = sort
        }
    }
}

extension Bluesky.AppBskyActorDefsThreadViewPref.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyActorDefsThreadViewPref.Sort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oldest": .oldest
            case "newest": .newest
            case "most-likes": .mostLikes
            case "random": .random
            case "hotness": .hotness
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oldest: "oldest"
        case .newest: "newest"
        case .mostLikes: "most-likes"
        case .random: "random"
        case .hotness: "hotness"
        case .other(let value): value
        }
    }
}

extension Bluesky.AppBskyActorDefsThreadViewPref {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyActorDefsThreadViewPref = "app.bsky.actor.defs#threadViewPref"
    }
}

extension Bluesky.AppBskyActorDefsThreadViewPref {
    public enum Sort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oldest
        case newest
        case mostLikes
        case random
        case hotness
        case other(String)
    }
}
