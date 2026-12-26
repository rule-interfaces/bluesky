public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxDefsPolicyView: Hashable, Sendable, JSON.Coded {
        public var key: String
        @Named("displayName")
        public var displayName: String
        public var link: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(key: String, displayName: String, link: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.key = key
            self.displayName = displayName
            self.link = link
        }
    }
}
