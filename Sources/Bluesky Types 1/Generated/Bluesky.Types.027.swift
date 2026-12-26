public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyGraphDefsNotFoundActor: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyGraphDefsNotFoundActor.TypeValue
        public var actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>
        @Named("notFound")
        public let notFound: Bluesky.AppBskyGraphDefsNotFoundActor.NotFound

        public init(actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>) {
            self.actor = actor
            self.type = .appBskyGraphDefsNotFoundActor
            self.notFound = .`true`
        }

        private init(type: Bluesky.AppBskyGraphDefsNotFoundActor.TypeValue, actor: Coder::Coder.Text<Bluesky.ATProtocol.Identifier>, notFound: Bluesky.AppBskyGraphDefsNotFoundActor.NotFound) {
            self.type = type
            self.actor = actor
            self.notFound = notFound
        }
    }
}

extension Bluesky.AppBskyGraphDefsNotFoundActor.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyGraphDefsNotFoundActor.NotFound {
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

extension Bluesky.AppBskyGraphDefsNotFoundActor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyGraphDefsNotFoundActor = "app.bsky.graph.defs#notFoundActor"
    }
}

extension Bluesky.AppBskyGraphDefsNotFoundActor {
    public enum NotFound: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
