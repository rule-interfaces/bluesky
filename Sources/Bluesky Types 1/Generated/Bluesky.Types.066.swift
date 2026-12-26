public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoLexiconSchema: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ComAtprotoLexiconSchema.TypeValue
        public var lexicon: Int64

        public init(lexicon: Int64) {
            self.lexicon = lexicon
            self.type = .comAtprotoLexiconSchema
        }

        private init(type: Bluesky.ComAtprotoLexiconSchema.TypeValue, lexicon: Int64) {
            self.type = type
            self.lexicon = lexicon
        }
    }
}

extension Bluesky.ComAtprotoLexiconSchema.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ComAtprotoLexiconSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comAtprotoLexiconSchema = "com.atproto.lexicon.schema"
    }
}
