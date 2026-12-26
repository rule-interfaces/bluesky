public import Bluesky
public import Bluesky_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneReportGetStatGroupDetailsReportTypeBreakdown: Hashable, Sendable, JSON.Coded {
        @Named("totalCount")
        public var totalCount: Int64
        public var stats: [Bluesky.ToolsOzoneReportGetStatGroupDetailsReportTypeStats]

        public init(totalCount: Int64, stats: [Bluesky.ToolsOzoneReportGetStatGroupDetailsReportTypeStats]) {
            self.totalCount = totalCount
            self.stats = stats
        }
    }
}
