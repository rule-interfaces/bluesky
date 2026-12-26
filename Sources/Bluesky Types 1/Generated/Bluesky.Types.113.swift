public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxGetUnreadCountUnreadCounts: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var reports: Int64?
        public var subjects: Int64?
        @Named("accountStatus")
        public var accountStatus: Int64?

        public init(total: Int64, reports: Int64? = nil, subjects: Int64? = nil, accountStatus: Int64? = nil) {
            self.total = total
            self.reports = reports
            self.subjects = subjects
            self.accountStatus = accountStatus
        }
    }
}
