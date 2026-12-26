public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyUnspeccedGetTaggedSuggestionsSuggestion: Hashable, Sendable, JSON.Coded {
        public var tag: String
        @Named("subjectType")
        public var subjectType: Bluesky.AppBskyUnspeccedGetTaggedSuggestionsSuggestion.SubjectType
        public var subject: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(tag: String, subjectType: Bluesky.AppBskyUnspeccedGetTaggedSuggestionsSuggestion.SubjectType, subject: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.tag = tag
            self.subjectType = subjectType
            self.subject = subject
        }
    }
}

extension Bluesky.AppBskyUnspeccedGetTaggedSuggestionsSuggestion.SubjectType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "actor": .actor
            case "feed": .feed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .actor: "actor"
        case .feed: "feed"
        case .other(let value): value
        }
    }
}

extension Bluesky.AppBskyUnspeccedGetTaggedSuggestionsSuggestion {
    public enum SubjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case actor
        case feed
        case other(String)
    }
}
