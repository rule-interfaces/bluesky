import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsMutedWord: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var targets: [Bluesky.AppBskyActorDefsMutedWord.Targets]
        public var id: String?
        @Named("actorTarget")
        public var actorTarget: Bluesky.AppBskyActorDefsMutedWord.ActorTarget?
        @Named("expiresAt")
        public var expiresAt: String?

        public init(value: String, targets: [Bluesky.AppBskyActorDefsMutedWord.Targets], id: String? = nil, actorTarget: Bluesky.AppBskyActorDefsMutedWord.ActorTarget? = nil, expiresAt: String? = nil)
        {
            self.value = value
            self.targets = targets
            self.id = id
            self.actorTarget = actorTarget
            self.expiresAt = expiresAt
        }
    }
}

extension Bluesky.AppBskyActorDefsMutedWord {
    public enum Targets: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case content
        case tag
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "content": .content
                case "tag": .tag
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .content: "content"
            case .tag: "tag"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.AppBskyActorDefsMutedWord {
    public enum ActorTarget: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case all
        case excludeFollowing
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "all": .all
                case "exclude-following": .excludeFollowing
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .all: "all"
            case .excludeFollowing: "exclude-following"
            case .other(let value): value
            }
        }
    }
}
