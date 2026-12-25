import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneQueueDefsQueueView: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: String
        @Named("createdBy")
        public var createdBy: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var enabled: Bool
        public var stats: Bluesky.ToolsOzoneQueueDefsQueueStats
        @Named("subjectTypes")
        public var subjectTypes: [Bluesky.ToolsOzoneQueueDefsQueueView.SubjectTypes]?
        public var collection: String?
        @Named("reportTypes")
        public var reportTypes: [String]?
        @Named("reporterTags")
        public var reporterTags: [String]?
        @Named("accountTags")
        public var accountTags: [String]?
        public var description: String?
        @Named("recommendedPolicies")
        public var recommendedPolicies: [String]?
        @Named("recommendedLabels")
        public var recommendedLabels: [String]?
        @Named("deletedAt")
        public var deletedAt: String?
        @Named("strictAccess")
        public var strictAccess: Bool?

        public init(
            id: Int64,
            name: String,
            createdBy: String,
            createdAt: String,
            updatedAt: String,
            enabled: Bool,
            stats: Bluesky.ToolsOzoneQueueDefsQueueStats,
            subjectTypes: [Bluesky.ToolsOzoneQueueDefsQueueView.SubjectTypes]? = nil,
            collection: String? = nil,
            reportTypes: [String]? = nil,
            reporterTags: [String]? = nil,
            accountTags: [String]? = nil,
            description: String? = nil,
            recommendedPolicies: [String]? = nil,
            recommendedLabels: [String]? = nil,
            deletedAt: String? = nil,
            strictAccess: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.enabled = enabled
            self.stats = stats
            self.subjectTypes = subjectTypes
            self.collection = collection
            self.reportTypes = reportTypes
            self.reporterTags = reporterTags
            self.accountTags = accountTags
            self.description = description
            self.recommendedPolicies = recommendedPolicies
            self.recommendedLabels = recommendedLabels
            self.deletedAt = deletedAt
            self.strictAccess = strictAccess
        }
    }
}

extension Bluesky.ToolsOzoneQueueDefsQueueView {
    public enum SubjectTypes: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case account
        case record
        case message
        case conversation
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "account": .account
                case "record": .record
                case "message": .message
                case "conversation": .conversation
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .account: "account"
            case .record: "record"
            case .message: "message"
            case .conversation: "conversation"
            case .other(let value): value
            }
        }
    }
}
