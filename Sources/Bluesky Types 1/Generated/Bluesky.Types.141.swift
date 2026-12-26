public import Bluesky
public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsReporterStats: Hashable, Sendable, JSON.Coded {
        public var did: Coder::Coder.Text<W3C.DID>
        @Named("accountReportCount")
        public var accountReportCount: Int64
        @Named("recordReportCount")
        public var recordReportCount: Int64
        @Named("reportedAccountCount")
        public var reportedAccountCount: Int64
        @Named("reportedRecordCount")
        public var reportedRecordCount: Int64
        @Named("takendownAccountCount")
        public var takendownAccountCount: Int64
        @Named("takendownRecordCount")
        public var takendownRecordCount: Int64
        @Named("labeledAccountCount")
        public var labeledAccountCount: Int64
        @Named("labeledRecordCount")
        public var labeledRecordCount: Int64

        public init(
            did: Coder::Coder.Text<W3C.DID>,
            accountReportCount: Int64,
            recordReportCount: Int64,
            reportedAccountCount: Int64,
            reportedRecordCount: Int64,
            takendownAccountCount: Int64,
            takendownRecordCount: Int64,
            labeledAccountCount: Int64,
            labeledRecordCount: Int64
        ) {
            self.did = did
            self.accountReportCount = accountReportCount
            self.recordReportCount = recordReportCount
            self.reportedAccountCount = reportedAccountCount
            self.reportedRecordCount = reportedRecordCount
            self.takendownAccountCount = takendownAccountCount
            self.takendownRecordCount = takendownRecordCount
            self.labeledAccountCount = labeledAccountCount
            self.labeledRecordCount = labeledRecordCount
        }
    }
}
