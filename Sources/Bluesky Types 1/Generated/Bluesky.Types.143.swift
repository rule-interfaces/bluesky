public import Bluesky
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
    public struct ToolsOzoneModerationDefsScheduledActionView: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public let action: Bluesky.ToolsOzoneModerationDefsScheduledActionView.Action
        public var did: Coder::Coder.Text<W3C.DID>
        @Named("createdBy")
        public var createdBy: Coder::Coder.Text<W3C.DID>
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Bluesky.ToolsOzoneModerationDefsScheduledActionView.Status
        @Named("eventData")
        public var eventData: JSON?
        @Named("executeAt")
        public var executeAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("executeAfter")
        public var executeAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("executeUntil")
        public var executeUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("randomizeExecution")
        public var randomizeExecution: Bool?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastExecutedAt")
        public var lastExecutedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastFailureReason")
        public var lastFailureReason: String?
        @Named("executionEventId")
        public var executionEventId: Int64?

        public init(
            id: Int64,
            did: Coder::Coder.Text<W3C.DID>,
            createdBy: Coder::Coder.Text<W3C.DID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Bluesky.ToolsOzoneModerationDefsScheduledActionView.Status,
            eventData: JSON? = nil,
            executeAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            executeAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            executeUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            randomizeExecution: Bool? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastExecutedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastFailureReason: String? = nil,
            executionEventId: Int64? = nil
        ) {
            self.id = id
            self.did = did
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.status = status
            self.eventData = eventData
            self.executeAt = executeAt
            self.executeAfter = executeAfter
            self.executeUntil = executeUntil
            self.randomizeExecution = randomizeExecution
            self.updatedAt = updatedAt
            self.lastExecutedAt = lastExecutedAt
            self.lastFailureReason = lastFailureReason
            self.executionEventId = executionEventId
            self.action = .takedown
        }

        private init(
            id: Int64,
            action: Bluesky.ToolsOzoneModerationDefsScheduledActionView.Action,
            did: Coder::Coder.Text<W3C.DID>,
            createdBy: Coder::Coder.Text<W3C.DID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Bluesky.ToolsOzoneModerationDefsScheduledActionView.Status,
            eventData: JSON?,
            executeAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            executeAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            executeUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            randomizeExecution: Bool?,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            lastExecutedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            lastFailureReason: String?,
            executionEventId: Int64?
        ) {
            self.id = id
            self.action = action
            self.did = did
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.status = status
            self.eventData = eventData
            self.executeAt = executeAt
            self.executeAfter = executeAfter
            self.executeUntil = executeUntil
            self.randomizeExecution = randomizeExecution
            self.updatedAt = updatedAt
            self.lastExecutedAt = lastExecutedAt
            self.lastFailureReason = lastFailureReason
            self.executionEventId = executionEventId
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsScheduledActionView.Action {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsScheduledActionView.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "executed": .executed
            case "cancelled": .cancelled
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .executed: "executed"
        case .cancelled: "cancelled"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsScheduledActionView {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case takedown
    }
}

extension Bluesky.ToolsOzoneModerationDefsScheduledActionView {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case executed
        case cancelled
        case failed
        case other(String)
    }
}
