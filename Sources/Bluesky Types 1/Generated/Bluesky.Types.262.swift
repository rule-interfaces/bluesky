public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsRecordHosting: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsRecordHosting.TypeValue
        public var status: Bluesky.ToolsOzoneModerationDefsRecordHosting.Status
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deletedAt")
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            status: Bluesky.ToolsOzoneModerationDefsRecordHosting.Status,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.status = status
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.deletedAt = deletedAt
            self.type = .toolsOzoneModerationDefsRecordHosting
        }

        private init(
            type: Bluesky.ToolsOzoneModerationDefsRecordHosting.TypeValue,
            status: Bluesky.ToolsOzoneModerationDefsRecordHosting.Status,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.status = status
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.deletedAt = deletedAt
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsRecordHosting.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsRecordHosting.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deleted": .deleted
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deleted: "deleted"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsRecordHosting {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsRecordHosting = "tools.ozone.moderation.defs#recordHosting"
    }
}

extension Bluesky.ToolsOzoneModerationDefsRecordHosting {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deleted
        case unknown
        case other(String)
    }
}
