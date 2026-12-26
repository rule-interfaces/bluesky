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
    public struct AppBskyEmbedRecordViewBlocked: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyEmbedRecordViewBlocked.TypeValue
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public let blocked: Bluesky.AppBskyEmbedRecordViewBlocked.Blocked
        public var author: Bluesky.AppBskyFeedDefsBlockedAuthor

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, author: Bluesky.AppBskyFeedDefsBlockedAuthor) {
            self.uri = uri
            self.author = author
            self.type = .appBskyEmbedRecordViewBlocked
            self.blocked = .`true`
        }

        private init(
            type: Bluesky.AppBskyEmbedRecordViewBlocked.TypeValue,
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            blocked: Bluesky.AppBskyEmbedRecordViewBlocked.Blocked,
            author: Bluesky.AppBskyFeedDefsBlockedAuthor
        ) {
            self.type = type
            self.uri = uri
            self.blocked = blocked
            self.author = author
        }
    }
}

extension Bluesky.AppBskyEmbedRecordViewBlocked.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyEmbedRecordViewBlocked.Blocked {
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

extension Bluesky.AppBskyEmbedRecordViewBlocked {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyEmbedRecordViewBlocked = "app.bsky.embed.record#viewBlocked"
    }
}

extension Bluesky.AppBskyEmbedRecordViewBlocked {
    public enum Blocked: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
