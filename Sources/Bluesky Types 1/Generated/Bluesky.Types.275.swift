public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsProfileAssociatedGerm: Hashable, Sendable, JSON.Coded {
        @Named("messageMeUrl")
        public var messageMeUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("showButtonTo")
        public var showButtonTo: Bluesky.AppBskyActorDefsProfileAssociatedGerm.ShowButtonTo

        public init(messageMeUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>, showButtonTo: Bluesky.AppBskyActorDefsProfileAssociatedGerm.ShowButtonTo) {
            self.messageMeUrl = messageMeUrl
            self.showButtonTo = showButtonTo
        }
    }
}

extension Bluesky.AppBskyActorDefsProfileAssociatedGerm.ShowButtonTo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "usersIFollow": .usersIFollow
            case "everyone": .everyone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usersIFollow: "usersIFollow"
        case .everyone: "everyone"
        case .other(let value): value
        }
    }
}

extension Bluesky.AppBskyActorDefsProfileAssociatedGerm {
    public enum ShowButtonTo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usersIFollow
        case everyone
        case other(String)
    }
}
