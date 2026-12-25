import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsAccountStrike: Hashable, Sendable, JSON.Coded {
        @Named("activeStrikeCount")
        public var activeStrikeCount: Int64?
        @Named("totalStrikeCount")
        public var totalStrikeCount: Int64?
        @Named("firstStrikeAt")
        public var firstStrikeAt: String?
        @Named("lastStrikeAt")
        public var lastStrikeAt: String?

        public init(activeStrikeCount: Int64? = nil, totalStrikeCount: Int64? = nil, firstStrikeAt: String? = nil, lastStrikeAt: String? = nil) {
            self.activeStrikeCount = activeStrikeCount
            self.totalStrikeCount = totalStrikeCount
            self.firstStrikeAt = firstStrikeAt
            self.lastStrikeAt = lastStrikeAt
        }
    }
}
