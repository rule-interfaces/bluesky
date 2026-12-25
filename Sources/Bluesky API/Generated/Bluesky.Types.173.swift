import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsAccountEvent: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var active: Bool
        public var timestamp: String
        public var comment: String?
        public var status: Bluesky.ToolsOzoneModerationDefsAccountEvent.Status?

        public init(type: String, active: Bool, timestamp: String, comment: String? = nil, status: Bluesky.ToolsOzoneModerationDefsAccountEvent.Status? = nil) {
            self.type = type
            self.active = active
            self.timestamp = timestamp
            self.comment = comment
            self.status = status
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsAccountEvent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case unknown
        case deactivated
        case deleted
        case takendown
        case suspended
        case tombstoned
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "unknown": .unknown
                case "deactivated": .deactivated
                case "deleted": .deleted
                case "takendown": .takendown
                case "suspended": .suspended
                case "tombstoned": .tombstoned
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .unknown: "unknown"
            case .deactivated: "deactivated"
            case .deleted: "deleted"
            case .takendown: "takendown"
            case .suspended: "suspended"
            case .tombstoned: "tombstoned"
            case .other(let value): value
            }
        }
    }
}
