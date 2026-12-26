public import Bluesky
public import Bluesky_AT_Protocol
import Bluesky_AT_Protocol_JSON
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsRecordEvent: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsRecordEvent.TypeValue
        public var op: Bluesky.ToolsOzoneModerationDefsRecordEvent.Op
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var comment: String?
        public var cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>?

        public init(
            op: Bluesky.ToolsOzoneModerationDefsRecordEvent.Op,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            comment: String? = nil,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>? = nil
        ) {
            self.op = op
            self.timestamp = timestamp
            self.comment = comment
            self.cid = cid
            self.type = .toolsOzoneModerationDefsRecordEvent
        }

        private init(
            type: Bluesky.ToolsOzoneModerationDefsRecordEvent.TypeValue,
            op: Bluesky.ToolsOzoneModerationDefsRecordEvent.Op,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            comment: String?,
            cid: Coder::Coder.Text<Bluesky.ATProtocol.CID>?
        ) {
            self.type = type
            self.op = op
            self.timestamp = timestamp
            self.comment = comment
            self.cid = cid
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsRecordEvent.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsRecordEvent.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            case "delete": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .delete: "delete"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsRecordEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsRecordEvent = "tools.ozone.moderation.defs#recordEvent"
    }
}

extension Bluesky.ToolsOzoneModerationDefsRecordEvent {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case delete
        case other(String)
    }
}
