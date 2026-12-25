import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsRecordEvent: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public var type: String
        public var op: Bluesky.ToolsOzoneModerationDefsRecordEvent.Op
        public var timestamp: String
        public var comment: String?
        public var cid: String?

        public init(type: String, op: Bluesky.ToolsOzoneModerationDefsRecordEvent.Op, timestamp: String, comment: String? = nil, cid: String? = nil) {
            self.type = type
            self.op = op
            self.timestamp = timestamp
            self.comment = comment
            self.cid = cid
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsRecordEvent {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case create
        case update
        case delete
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "create": .create
                case "update": .update
                case "delete": .delete
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .create: "create"
            case .update: "update"
            case .delete: "delete"
            case .other(let value): value
            }
        }
    }
}
