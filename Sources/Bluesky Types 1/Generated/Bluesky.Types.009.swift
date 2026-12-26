public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsInterestsPref: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyActorDefsInterestsPref.TypeValue
        public var tags: [String]
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(tags: [String], updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.tags = tags
            self.updatedAt = updatedAt
            self.type = .appBskyActorDefsInterestsPref
        }

        private init(type: Bluesky.AppBskyActorDefsInterestsPref.TypeValue, tags: [String], updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.type = type
            self.tags = tags
            self.updatedAt = updatedAt
        }
    }
}

extension Bluesky.AppBskyActorDefsInterestsPref.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyActorDefsInterestsPref {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyActorDefsInterestsPref = "app.bsky.actor.defs#interestsPref"
    }
}
