public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneReportGetStatGroupDetailsReportTypeStats: Hashable, Sendable, JSON.Coded {
        @Named("reportType")
        public var reportType: String
        @Named("inboundCount")
        public var inboundCount: Int64

        public init(reportType: String, inboundCount: Int64) {
            self.reportType = reportType
            self.inboundCount = inboundCount
        }
    }
}
