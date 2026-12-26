public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationScheduleActionSchedulingConfig: Hashable, Sendable, JSON.Coded {
        @Named("executeAt")
        public var executeAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("executeAfter")
        public var executeAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("executeUntil")
        public var executeUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            executeAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            executeAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            executeUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.executeAt = executeAt
            self.executeAfter = executeAfter
            self.executeUntil = executeUntil
        }
    }
}
