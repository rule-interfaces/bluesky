public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoMemberspacePolicy: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ComAtprotoMemberspacePolicy.TypeValue
        @Named("publicRead")
        public var publicRead: Bool?
        @Named("publicWrite")
        public var publicWrite: Bool?
        @Named("allowedApps")
        public var allowedApps: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        @Named("publishPolicy")
        public var publishPolicy: Bool?
        @Named("publishMembers")
        public var publishMembers: Bool?

        public init(publicRead: Bool? = nil, publicWrite: Bool? = nil, allowedApps: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil, publishPolicy: Bool? = nil, publishMembers: Bool? = nil) {
            self.publicRead = publicRead
            self.publicWrite = publicWrite
            self.allowedApps = allowedApps
            self.publishPolicy = publishPolicy
            self.publishMembers = publishMembers
            self.type = .comAtprotoMemberspacePolicy
        }

        private init(
            type: Bluesky.ComAtprotoMemberspacePolicy.TypeValue,
            publicRead: Bool?,
            publicWrite: Bool?,
            allowedApps: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?,
            publishPolicy: Bool?,
            publishMembers: Bool?
        ) {
            self.type = type
            self.publicRead = publicRead
            self.publicWrite = publicWrite
            self.allowedApps = allowedApps
            self.publishPolicy = publishPolicy
            self.publishMembers = publishMembers
        }
    }
}

extension Bluesky.ComAtprotoMemberspacePolicy.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ComAtprotoMemberspacePolicy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comAtprotoMemberspacePolicy = "com.atproto.memberspace.policy"
    }
}
