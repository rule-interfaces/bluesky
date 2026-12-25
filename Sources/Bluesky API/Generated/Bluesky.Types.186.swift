public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationGetAccountTimelineTimelineItem: Hashable, Sendable, JSON.Coded {
        public var day: String
        public var summary: [Bluesky.ToolsOzoneModerationGetAccountTimelineTimelineItemSummary]

        public init(day: String, summary: [Bluesky.ToolsOzoneModerationGetAccountTimelineTimelineItemSummary]) {
            self.day = day
            self.summary = summary
        }
    }
}
