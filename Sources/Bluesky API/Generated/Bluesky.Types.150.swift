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

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxAppealActionedSubjectActionRef: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var id: Int64

        public init(type: String, id: Int64) {
            self.type = type
            self.id = id
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxAppealActionedSubjectLabelRef: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var val: String

        public init(type: String, val: String) {
            self.type = type
            self.val = val
        }
    }
}
