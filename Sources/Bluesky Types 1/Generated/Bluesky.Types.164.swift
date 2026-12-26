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
    public struct ToolsOzoneVerificationGrantVerificationsVerificationInput: Hashable, Sendable, JSON.Coded {
        public var subject: Coder::Coder.Text<W3C.DID>
        public var handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>
        @Named("displayName")
        public var displayName: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(subject: Coder::Coder.Text<W3C.DID>, handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>, displayName: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.subject = subject
            self.handle = handle
            self.displayName = displayName
            self.createdAt = createdAt
        }
    }
}
