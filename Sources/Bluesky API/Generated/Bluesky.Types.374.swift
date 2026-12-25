import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsProfileAssociatedGerm: Hashable, Sendable, JSON.Coded {
        @Named("messageMeUrl")
        public var messageMeUrl: String
        @Named("showButtonTo")
        public var showButtonTo: Bluesky.AppBskyActorDefsProfileAssociatedGerm.ShowButtonTo

        public init(messageMeUrl: String, showButtonTo: Bluesky.AppBskyActorDefsProfileAssociatedGerm.ShowButtonTo) {
            self.messageMeUrl = messageMeUrl
            self.showButtonTo = showButtonTo
        }
    }
}

extension Bluesky.AppBskyActorDefsProfileAssociatedGerm {
    public enum ShowButtonTo: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case usersIFollow
        case everyone
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "usersIFollow": .usersIFollow
                case "everyone": .everyone
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .usersIFollow: "usersIFollow"
            case .everyone: "everyone"
            case .other(let value): value
            }
        }
    }
}
