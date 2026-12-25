import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsThreadViewPref: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var sort: Bluesky.AppBskyActorDefsThreadViewPref.Sort?

        public init(type: String, sort: Bluesky.AppBskyActorDefsThreadViewPref.Sort? = nil) {
            self.type = type
            self.sort = sort
        }
    }
}

extension Bluesky.AppBskyActorDefsThreadViewPref {
    public enum Sort: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case oldest
        case newest
        case mostLikes
        case random
        case hotness
        case other(String)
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
        public var rawValue: String {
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
}
