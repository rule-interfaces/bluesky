public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsAccountHosting: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsAccountHosting.TypeValue
        public var status: Bluesky.ToolsOzoneModerationDefsAccountHosting.Status
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deletedAt")
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deactivatedAt")
        public var deactivatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("reactivatedAt")
        public var reactivatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            status: Bluesky.ToolsOzoneModerationDefsAccountHosting.Status,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deactivatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            reactivatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.status = status
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.deletedAt = deletedAt
            self.deactivatedAt = deactivatedAt
            self.reactivatedAt = reactivatedAt
            self.type = .toolsOzoneModerationDefsAccountHosting
        }

        private init(
            type: Bluesky.ToolsOzoneModerationDefsAccountHosting.TypeValue,
            status: Bluesky.ToolsOzoneModerationDefsAccountHosting.Status,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            deactivatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            reactivatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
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

extension Bluesky.ToolsOzoneModerationDefsAccountHosting.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsAccountHosting.Status {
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

    public var rawValue: String { description }

    public var description: String {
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

extension Bluesky.ToolsOzoneModerationDefsAccountHosting {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsAccountHosting = "tools.ozone.moderation.defs#accountHosting"
    }
}

extension Bluesky.ToolsOzoneModerationDefsAccountHosting {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case takendown
        case suspended
        case deleted
        case deactivated
        case unknown
        case other(String)
    }
}
