public import Bluesky
public import Coder
public import IETF_RFC_5646
public import JSON
import JSON_IETF_RFC_5646
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoLabelDefsLabelValueDefinitionStrings: Hashable, Sendable, JSON.Coded {
        public var lang: Coder::Coder.Text<IETF.RFC.`5646`.Tag>
        public var name: String
        public var description: String

        public init(lang: Coder::Coder.Text<IETF.RFC.`5646`.Tag>, name: String, description: String) {
            self.lang = lang
            self.name = name
            self.description = description
        }
    }
}
