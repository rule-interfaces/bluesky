public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsAccountEvent: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsAccountEvent.TypeValue
        public var active: Bool
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var comment: String?
        public var status: Bluesky.ToolsOzoneModerationDefsAccountEvent.Status?

        public init(active: Bool, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, comment: String? = nil, status: Bluesky.ToolsOzoneModerationDefsAccountEvent.Status? = nil) {
            self.active = active
            self.timestamp = timestamp
            self.comment = comment
            self.status = status
            self.type = .toolsOzoneModerationDefsAccountEvent
        }

        private init(
            type: Bluesky.ToolsOzoneModerationDefsAccountEvent.TypeValue,
            active: Bool,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            comment: String?,
            status: Bluesky.ToolsOzoneModerationDefsAccountEvent.Status?
        ) {
            self.type = type
            self.active = active
            self.timestamp = timestamp
            self.comment = comment
            self.status = status
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsAccountEvent.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsAccountEvent.Status {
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

    public var rawValue: String { description }

    public var description: String {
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

extension Bluesky.ToolsOzoneModerationDefsAccountEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsAccountEvent = "tools.ozone.moderation.defs#accountEvent"
    }
}

extension Bluesky.ToolsOzoneModerationDefsAccountEvent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case deactivated
        case deleted
        case takendown
        case suspended
        case tombstoned
        case other(String)
    }
}
