import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsRecordHosting: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var status: Bluesky.ToolsOzoneModerationDefsRecordHosting.Status
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("createdAt")
        public var createdAt: String?
        @Named("deletedAt")
        public var deletedAt: String?

        public init(type: String, status: Bluesky.ToolsOzoneModerationDefsRecordHosting.Status, updatedAt: String? = nil, createdAt: String? = nil, deletedAt: String? = nil) {
            self.type = type
            self.status = status
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.deletedAt = deletedAt
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsRecordHosting {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case deleted
        case unknown
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "deleted": .deleted
                case "unknown": .unknown
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .deleted: "deleted"
            case .unknown: "unknown"
            case .other(let value): value
            }
        }
    }
}
