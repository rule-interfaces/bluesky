public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsAccountStrike: Hashable, Sendable, JSON.Coded {
        @Named("activeStrikeCount")
        public var activeStrikeCount: Int64?
        @Named("totalStrikeCount")
        public var totalStrikeCount: Int64?
        @Named("firstStrikeAt")
        public var firstStrikeAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastStrikeAt")
        public var lastStrikeAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            activeStrikeCount: Int64? = nil,
            totalStrikeCount: Int64? = nil,
            firstStrikeAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastStrikeAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.activeStrikeCount = activeStrikeCount
            self.totalStrikeCount = totalStrikeCount
            self.firstStrikeAt = firstStrikeAt
            self.lastStrikeAt = lastStrikeAt
        }
    }
}
