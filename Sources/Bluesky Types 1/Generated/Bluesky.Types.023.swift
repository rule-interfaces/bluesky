public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsNotFoundPost: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyFeedDefsNotFoundPost.TypeValue
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        @Named("notFound")
        public let notFound: Bluesky.AppBskyFeedDefsNotFoundPost.NotFound

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.uri = uri
            self.type = .appBskyFeedDefsNotFoundPost
            self.notFound = .`true`
        }

        private init(type: Bluesky.AppBskyFeedDefsNotFoundPost.TypeValue, uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, notFound: Bluesky.AppBskyFeedDefsNotFoundPost.NotFound) {
            self.type = type
            self.uri = uri
            self.notFound = notFound
        }
    }
}

extension Bluesky.AppBskyFeedDefsNotFoundPost.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyFeedDefsNotFoundPost.NotFound {
    public static var coder: Bluesky.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Bluesky.AppBskyFeedDefsNotFoundPost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyFeedDefsNotFoundPost = "app.bsky.feed.defs#notFoundPost"
    }
}

extension Bluesky.AppBskyFeedDefsNotFoundPost {
    public enum NotFound: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
