public import Bluesky
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxDefsNotificationPreferences: Hashable, Sendable, JSON.Coded {
        public var reports: Bool
        public var account: Bool
        public var labels: Bool

        public init(reports: Bool, account: Bool, labels: Bool) {
            self.reports = reports
            self.account = account
            self.labels = labels
        }
    }
}
