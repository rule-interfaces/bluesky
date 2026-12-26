public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsHiddenPostsPref: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyActorDefsHiddenPostsPref.TypeValue
        public var items: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]

        public init(items: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]) {
            self.items = items
            self.type = .appBskyActorDefsHiddenPostsPref
        }

        private init(type: Bluesky.AppBskyActorDefsHiddenPostsPref.TypeValue, items: [Coder::Coder.Text<Bluesky.ATProtocol.URI>]) {
            self.type = type
            self.items = items
        }
    }
}

extension Bluesky.AppBskyActorDefsHiddenPostsPref.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyActorDefsHiddenPostsPref {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyActorDefsHiddenPostsPref = "app.bsky.actor.defs#hiddenPostsPref"
    }
}
