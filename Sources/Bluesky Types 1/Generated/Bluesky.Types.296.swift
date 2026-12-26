public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyEmbedRecordViewDetached: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyEmbedRecordViewDetached.TypeValue
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        public let detached: Bluesky.AppBskyEmbedRecordViewDetached.Detached

        public init(uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>) {
            self.uri = uri
            self.type = .appBskyEmbedRecordViewDetached
            self.detached = .`true`
        }

        private init(type: Bluesky.AppBskyEmbedRecordViewDetached.TypeValue, uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>, detached: Bluesky.AppBskyEmbedRecordViewDetached.Detached) {
            self.type = type
            self.uri = uri
            self.detached = detached
        }
    }
}

extension Bluesky.AppBskyEmbedRecordViewDetached.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyEmbedRecordViewDetached.Detached {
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

extension Bluesky.AppBskyEmbedRecordViewDetached {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyEmbedRecordViewDetached = "app.bsky.embed.record#viewDetached"
    }
}

extension Bluesky.AppBskyEmbedRecordViewDetached {
    public enum Detached: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
