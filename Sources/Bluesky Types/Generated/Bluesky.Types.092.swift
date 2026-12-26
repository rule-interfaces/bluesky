public import Bluesky
public import Bluesky_Types_1
public import Coder
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationCancelScheduledActionsCancellationResults: Hashable, Sendable, JSON.Coded {
        public var succeeded: [Coder::Coder.Text<W3C.DID>]
        public var failed: [Bluesky.ToolsOzoneModerationCancelScheduledActionsFailedCancellation]

        public init(succeeded: [Coder::Coder.Text<W3C.DID>], failed: [Bluesky.ToolsOzoneModerationCancelScheduledActionsFailedCancellation]) {
            self.succeeded = succeeded
            self.failed = failed
        }
    }
}
