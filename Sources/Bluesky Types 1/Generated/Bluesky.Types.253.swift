public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxDefsReportsSummary: Hashable, Sendable, JSON.Coded {
        @Named("reasonTypes")
        public var reasonTypes: [String]
        @Named("firstReportedOn")
        public var firstReportedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lastReportedOn")
        public var lastReportedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(reasonTypes: [String], firstReportedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, lastReportedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.reasonTypes = reasonTypes
            self.firstReportedOn = firstReportedOn
            self.lastReportedOn = lastReportedOn
        }
    }
}
