import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedDefsSkeletonSearchActor: Hashable, Sendable, JSON.Coded {
        public var did: String

        public init(did: String) {
            self.did = did
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetTaggedSuggestionsSuggestion: Hashable, Sendable, JSON.Coded {
        public var tag: String
        @Named("subjectType")
        public var subjectType: Bluesky.AppBskyUnspeccedGetTaggedSuggestionsSuggestion.SubjectType
        public var subject: String

        public init(tag: String, subjectType: Bluesky.AppBskyUnspeccedGetTaggedSuggestionsSuggestion.SubjectType, subject: String) {
            self.tag = tag
            self.subjectType = subjectType
            self.subject = subject
        }
    }
}

extension Bluesky.AppBskyUnspeccedGetTaggedSuggestionsSuggestion {
    public enum SubjectType: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case actor
        case feed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "actor": .actor
                case "feed": .feed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .actor: "actor"
            case .feed: "feed"
            case .other(let value): value
            }
        }
    }
}
