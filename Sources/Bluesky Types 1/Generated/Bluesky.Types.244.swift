public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoTempCheckHandleAvailabilitySuggestion: Hashable, Sendable, JSON.Coded {
        public var handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>
        public var method: String

        public init(handle: Coder::Coder.Text<Bluesky.ATProtocol.Handle>, method: String) {
            self.handle = handle
            self.method = method
        }
    }
}
