public import Bluesky
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationScheduleActionFailedScheduling: Hashable, Sendable, JSON.Coded {
        public var subject: Coder::Coder.Text<W3C.DID>
        public var error: String
        @Named("errorCode")
        public var errorCode: String?

        public init(subject: Coder::Coder.Text<W3C.DID>, error: String, errorCode: String? = nil) {
            self.subject = subject
            self.error = error
            self.errorCode = errorCode
        }
    }
}
