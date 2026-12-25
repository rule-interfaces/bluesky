import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationScheduleActionFailedScheduling: Hashable, Sendable, JSON.Coded {
        public var subject: String
        public var error: String
        @Named("errorCode")
        public var errorCode: String?

        public init(subject: String, error: String, errorCode: String? = nil) {
            self.subject = subject
            self.error = error
            self.errorCode = errorCode
        }
    }
}
