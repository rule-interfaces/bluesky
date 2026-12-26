public import Bluesky
public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoSpaceAuthorizeSpaceSyncNotify: Hashable, Sendable, JSON.Coded {
        public var endpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var token: String

        public init(endpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>, token: String) {
            self.endpoint = endpoint
            self.token = token
        }
    }
}
