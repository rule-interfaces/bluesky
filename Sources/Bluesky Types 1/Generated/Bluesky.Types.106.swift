public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxAckPushNotificationsItem: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        @Named("leaseToken")
        public var leaseToken: String

        public init(id: Int64, leaseToken: String) {
            self.id = id
            self.leaseToken = leaseToken
        }
    }
}
