public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationScheduleActionScheduledActionResults: Hashable, Sendable, JSON.Coded {
        public var succeeded: [String]
        public var failed: [Bluesky.ToolsOzoneModerationScheduleActionFailedScheduling]

        public init(succeeded: [String], failed: [Bluesky.ToolsOzoneModerationScheduleActionFailedScheduling]) {
            self.succeeded = succeeded
            self.failed = failed
        }
    }
}
