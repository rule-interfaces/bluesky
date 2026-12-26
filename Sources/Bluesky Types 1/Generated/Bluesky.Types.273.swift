public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsProfileAssociatedChat: Hashable, Sendable, JSON.Coded {
        @Named("allowIncoming")
        public var allowIncoming: Bluesky.AppBskyActorDefsProfileAssociatedChat.AllowIncoming
        @Named("allowGroupInvites")
        public var allowGroupInvites: Bluesky.AppBskyActorDefsProfileAssociatedChat.AllowGroupInvites?

        public init(allowIncoming: Bluesky.AppBskyActorDefsProfileAssociatedChat.AllowIncoming, allowGroupInvites: Bluesky.AppBskyActorDefsProfileAssociatedChat.AllowGroupInvites? = nil) {
            self.allowIncoming = allowIncoming
            self.allowGroupInvites = allowGroupInvites
        }
    }
}

extension Bluesky.AppBskyActorDefsProfileAssociatedChat.AllowIncoming {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "none": .none
            case "following": .following
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .none: "none"
        case .following: "following"
        case .other(let value): value
        }
    }
}

extension Bluesky.AppBskyActorDefsProfileAssociatedChat.AllowGroupInvites {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "none": .none
            case "following": .following
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .none: "none"
        case .following: "following"
        case .other(let value): value
        }
    }
}

extension Bluesky.AppBskyActorDefsProfileAssociatedChat {
    public enum AllowIncoming: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case following
        case other(String)
    }
}

extension Bluesky.AppBskyActorDefsProfileAssociatedChat {
    public enum AllowGroupInvites: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case following
        case other(String)
    }
}
