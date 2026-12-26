public import Bluesky
public import Coder
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneVerificationGrantVerificationsGrantError: Hashable, Sendable, JSON.Coded {
        public var error: String
        public var subject: Coder::Coder.Text<W3C.DID>

        public init(error: String, subject: Coder::Coder.Text<W3C.DID>) {
            self.error = error
            self.subject = subject
        }
    }
}
