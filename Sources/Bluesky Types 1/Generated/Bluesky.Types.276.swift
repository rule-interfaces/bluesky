public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBskyActorDefsVerificationView: Hashable, Sendable, JSON.Coded {
        public var issuer: Coder::Coder.Text<W3C.DID>
        public var uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>
        @Named("isValid")
        public var isValid: Bool
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("issuerDisplayName")
        public var issuerDisplayName: String?
        @Named("issuerHandle")
        public var issuerHandle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>?

        public init(
            issuer: Coder::Coder.Text<W3C.DID>,
            uri: Coder::Coder.Text<Bluesky.ATProtocol.URI>,
            isValid: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            issuerDisplayName: String? = nil,
            issuerHandle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>? = nil
        ) {
            self.issuer = issuer
            self.uri = uri
            self.isValid = isValid
            self.createdAt = createdAt
            self.issuerDisplayName = issuerDisplayName
            self.issuerHandle = issuerHandle
        }
    }
}
