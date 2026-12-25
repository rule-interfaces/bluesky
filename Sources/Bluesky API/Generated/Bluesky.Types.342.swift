import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxDefsReportsSummary: Hashable, Sendable, JSON.Coded {
        @Named("reasonTypes")
        public var reasonTypes: [String]
        @Named("firstReportedOn")
        public var firstReportedOn: String
        @Named("lastReportedOn")
        public var lastReportedOn: String

        public init(reasonTypes: [String], firstReportedOn: String, lastReportedOn: String) {
            self.reasonTypes = reasonTypes
            self.firstReportedOn = firstReportedOn
            self.lastReportedOn = lastReportedOn
        }
    }
}
