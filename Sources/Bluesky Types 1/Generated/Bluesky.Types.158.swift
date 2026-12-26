public import Bluesky
public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneServerGetConfigServiceConfig: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.url = url
        }
    }
}
