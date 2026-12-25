import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationScheduleActionSchedulingConfig: Hashable, Sendable, JSON.Coded {
        @Named("executeAt")
        public var executeAt: String?
        @Named("executeAfter")
        public var executeAfter: String?
        @Named("executeUntil")
        public var executeUntil: String?

        public init(executeAt: String? = nil, executeAfter: String? = nil, executeUntil: String? = nil) {
            self.executeAt = executeAt
            self.executeAfter = executeAfter
            self.executeUntil = executeUntil
        }
    }
}
