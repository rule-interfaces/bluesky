import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsAccountHosting: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var status: Bluesky.ToolsOzoneModerationDefsAccountHosting.Status
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("createdAt")
        public var createdAt: String?
        @Named("deletedAt")
        public var deletedAt: String?
        @Named("deactivatedAt")
        public var deactivatedAt: String?
        @Named("reactivatedAt")
        public var reactivatedAt: String?

        public init(
            type: String,
            status: Bluesky.ToolsOzoneModerationDefsAccountHosting.Status,
            updatedAt: String? = nil,
            createdAt: String? = nil,
            deletedAt: String? = nil,
            deactivatedAt: String? = nil,
            reactivatedAt: String? = nil
        ) {
            self.type = type
            self.status = status
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.deletedAt = deletedAt
            self.deactivatedAt = deactivatedAt
            self.reactivatedAt = reactivatedAt
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsAccountHosting {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case takendown
        case suspended
        case deleted
        case deactivated
        case unknown
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "takendown": .takendown
                case "suspended": .suspended
                case "deleted": .deleted
                case "deactivated": .deactivated
                case "unknown": .unknown
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .takendown: "takendown"
            case .suspended: "suspended"
            case .deleted: "deleted"
            case .deactivated: "deactivated"
            case .unknown: "unknown"
            case .other(let value): value
            }
        }
    }
}
