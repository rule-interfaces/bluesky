public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModerationDetail: Hashable, Sendable, JSON.Coded {
        @Named("subjectStatus")
        public var subjectStatus: Bluesky.ToolsOzoneModerationDefsSubjectStatusView?

        public init(subjectStatus: Bluesky.ToolsOzoneModerationDefsSubjectStatusView? = nil) {
            self.subjectStatus = subjectStatus
        }
    }
}
