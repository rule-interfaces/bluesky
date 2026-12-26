public import Bluesky
public import Coder
public import IETF_RFC_5646
public import JSON
import JSON_IETF_RFC_5646
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyDraftDefsDraftEmbedCaption: Hashable, Sendable, JSON.Coded {
        public var lang: Coder::Coder.Text<IETF.RFC.`5646`.Tag>
        public var content: String

        public init(lang: Coder::Coder.Text<IETF.RFC.`5646`.Tag>, content: String) {
            self.lang = lang
            self.content = content
        }
    }
}
