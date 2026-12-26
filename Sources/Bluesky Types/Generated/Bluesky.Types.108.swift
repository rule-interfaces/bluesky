public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Bluesky_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import W3C_DID
import W3C_DID_JSON

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneQueueDefsQueueView: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: String
        @Named("createdBy")
        public var createdBy: Coder::Coder.Text<W3C.DID>
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enabled: Bool
        public var stats: Bluesky.ToolsOzoneQueueDefsQueueStats
        @Named("subjectTypes")
        public var subjectTypes: [Bluesky.ToolsOzoneQueueDefsQueueView.SubjectTypes]?
        public var collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>?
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
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("strictAccess")
        public var strictAccess: Bool?

        public init(
            id: Int64,
            name: String,
            createdBy: Coder::Coder.Text<W3C.DID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            stats: Bluesky.ToolsOzoneQueueDefsQueueStats,
            subjectTypes: [Bluesky.ToolsOzoneQueueDefsQueueView.SubjectTypes]? = nil,
            collection: Coder::Coder.Text<Bluesky.ATProtocol.NSID>? = nil,
            reportTypes: [String]? = nil,
            reporterTags: [String]? = nil,
            accountTags: [String]? = nil,
            description: String? = nil,
            recommendedPolicies: [String]? = nil,
            recommendedLabels: [String]? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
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

extension Bluesky.ToolsOzoneQueueDefsQueueView.SubjectTypes {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .record: "record"
        case .message: "message"
        case .conversation: "conversation"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneQueueDefsQueueView {
    public enum SubjectTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case record
        case message
        case conversation
        case other(String)
    }
}
