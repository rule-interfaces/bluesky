public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyFeedDefsBlockedPost: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyFeedDefsBlockedPost.TypeValue
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public let blocked: Bluesky.AppBskyFeedDefsBlockedPost.Blocked
        public var author: Bluesky.AppBskyFeedDefsBlockedAuthor

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, author: Bluesky.AppBskyFeedDefsBlockedAuthor) {
            self.uri = uri
            self.author = author
            self.type = .appBskyFeedDefsBlockedPost
            self.blocked = .`true`
        }

        private init(
            type: Bluesky.AppBskyFeedDefsBlockedPost.TypeValue,
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            blocked: Bluesky.AppBskyFeedDefsBlockedPost.Blocked,
            author: Bluesky.AppBskyFeedDefsBlockedAuthor
        ) {
            self.type = type
            self.uri = uri
            self.blocked = blocked
            self.author = author
        }
    }
}

extension Bluesky.AppBskyFeedDefsBlockedPost.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyFeedDefsBlockedPost.Blocked {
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

extension Bluesky.AppBskyFeedDefsBlockedPost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyFeedDefsBlockedPost = "app.bsky.feed.defs#blockedPost"
    }
}

extension Bluesky.AppBskyFeedDefsBlockedPost {
    public enum Blocked: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
