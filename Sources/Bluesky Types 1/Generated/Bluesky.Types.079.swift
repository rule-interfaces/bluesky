public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoServerCreateInviteCodesAccountCodes: Hashable, Sendable, JSON.Coded {
        public var account: String
        public var codes: [String]

        public init(account: String, codes: [String]) {
            self.account = account
            self.codes = codes
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoServerDescribeServerLinks: Hashable, Sendable, JSON.Coded {
        @Named("privacyPolicy")
        public var privacyPolicy: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("termsOfService")
        public var termsOfService: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(privacyPolicy: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, termsOfService: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.privacyPolicy = privacyPolicy
            self.termsOfService = termsOfService
        }
    }
}
