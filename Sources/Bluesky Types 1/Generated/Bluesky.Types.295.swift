public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedRecordViewNotFound: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyEmbedRecordViewNotFound.TypeValue
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        @Named("notFound")
        public let notFound: Bluesky.AppBskyEmbedRecordViewNotFound.NotFound

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.uri = uri
            self.type = .appBskyEmbedRecordViewNotFound
            self.notFound = .`true`
        }

        private init(type: Bluesky.AppBskyEmbedRecordViewNotFound.TypeValue, uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, notFound: Bluesky.AppBskyEmbedRecordViewNotFound.NotFound) {
            self.type = type
            self.uri = uri
            self.notFound = notFound
        }
    }
}

extension Bluesky.AppBskyEmbedRecordViewNotFound.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyEmbedRecordViewNotFound.NotFound {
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

extension Bluesky.AppBskyEmbedRecordViewNotFound {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyEmbedRecordViewNotFound = "app.bsky.embed.record#viewNotFound"
    }
}

extension Bluesky.AppBskyEmbedRecordViewNotFound {
    public enum NotFound: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
