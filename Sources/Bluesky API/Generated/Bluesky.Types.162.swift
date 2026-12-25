public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationCancelScheduledActionsCancellationResults: Hashable, Sendable, JSON.Coded {
        public var succeeded: [String]
        public var failed: [Bluesky.ToolsOzoneModerationCancelScheduledActionsFailedCancellation]

        public init(succeeded: [String], failed: [Bluesky.ToolsOzoneModerationCancelScheduledActionsFailedCancellation]) {
            self.succeeded = succeeded
            self.failed = failed
        }
    }
}
