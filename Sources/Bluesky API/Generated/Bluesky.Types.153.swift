import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneInboxClaimPushNotificationsItem: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        @Named("leaseToken")
        public var leaseToken: String
        @Named("recipientDid")
        public var recipientDid: String
        public var reason: String
        public var category: Bluesky.ToolsOzoneInboxClaimPushNotificationsItem.Category
        public var target: Bluesky.ToolsOzoneInboxClaimPushNotificationsItem.Target
        @Named("createdAt")
        public var createdAt: String
        @Named("suspensionDurationHours")
        public var suspensionDurationHours: Int64?

        public init(
            id: Int64,
            leaseToken: String,
            recipientDid: String,
            reason: String,
            category: Bluesky.ToolsOzoneInboxClaimPushNotificationsItem.Category,
            target: Bluesky.ToolsOzoneInboxClaimPushNotificationsItem.Target,
            createdAt: String,
            suspensionDurationHours: Int64? = nil
        ) {
            self.id = id
            self.leaseToken = leaseToken
            self.recipientDid = recipientDid
            self.reason = reason
            self.category = category
            self.target = target
            self.createdAt = createdAt
            self.suspensionDurationHours = suspensionDurationHours
        }
    }
}

extension Bluesky.ToolsOzoneInboxClaimPushNotificationsItem {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case reports
        case account
        case labels
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "reports": .reports
                case "account": .account
                case "labels": .labels
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .reports: "reports"
            case .account: "account"
            case .labels: "labels"
            case .other(let value): value
            }
        }
    }
}

extension Bluesky.ToolsOzoneInboxClaimPushNotificationsItem {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case toolsOzoneInboxDefsReportRef(Bluesky.ToolsOzoneInboxDefsReportRef)
        indirect case toolsOzoneInboxDefsSubjectRef(Bluesky.ToolsOzoneInboxDefsSubjectRef)
        indirect case toolsOzoneInboxDefsStandingRef(Bluesky.ToolsOzoneInboxDefsStandingRef)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("tools.ozone.inbox.defs#reportRef") {
                        return .toolsOzoneInboxDefsReportRef(try Bluesky.ToolsOzoneInboxDefsReportRef.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.inbox.defs#subjectRef") {
                        return .toolsOzoneInboxDefsSubjectRef(try Bluesky.ToolsOzoneInboxDefsSubjectRef.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.inbox.defs#standingRef") {
                        return .toolsOzoneInboxDefsStandingRef(try Bluesky.ToolsOzoneInboxDefsStandingRef.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .toolsOzoneInboxDefsReportRef(let value): try Bluesky.ToolsOzoneInboxDefsReportRef.coder.json(value)
                    case .toolsOzoneInboxDefsSubjectRef(let value): try Bluesky.ToolsOzoneInboxDefsSubjectRef.coder.json(value)
                    case .toolsOzoneInboxDefsStandingRef(let value): try Bluesky.ToolsOzoneInboxDefsStandingRef.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
