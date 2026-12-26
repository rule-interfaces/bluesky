public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsPersonalDetailsPref: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.AppBskyActorDefsPersonalDetailsPref.TypeValue
        @Named("birthDate")
        public var birthDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(birthDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.birthDate = birthDate
            self.type = .appBskyActorDefsPersonalDetailsPref
        }

        private init(type: Bluesky.AppBskyActorDefsPersonalDetailsPref.TypeValue, birthDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.type = type
            self.birthDate = birthDate
        }
    }
}

extension Bluesky.AppBskyActorDefsPersonalDetailsPref.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.AppBskyActorDefsPersonalDetailsPref {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBskyActorDefsPersonalDetailsPref = "app.bsky.actor.defs#personalDetailsPref"
    }
}
