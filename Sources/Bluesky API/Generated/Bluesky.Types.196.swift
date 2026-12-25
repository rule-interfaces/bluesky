import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsScheduledActionView: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var action: String
        public var did: String
        @Named("createdBy")
        public var createdBy: String
        @Named("createdAt")
        public var createdAt: String
        public var status: Bluesky.ToolsOzoneModerationDefsScheduledActionView.Status
        @Named("eventData")
        public var eventData: JSON?
        @Named("executeAt")
        public var executeAt: String?
        @Named("executeAfter")
        public var executeAfter: String?
        @Named("executeUntil")
        public var executeUntil: String?
        @Named("randomizeExecution")
        public var randomizeExecution: Bool?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("lastExecutedAt")
        public var lastExecutedAt: String?
        @Named("lastFailureReason")
        public var lastFailureReason: String?
        @Named("executionEventId")
        public var executionEventId: Int64?

        public init(
            id: Int64,
            action: String,
            did: String,
            createdBy: String,
            createdAt: String,
            status: Bluesky.ToolsOzoneModerationDefsScheduledActionView.Status,
            eventData: JSON? = nil,
            executeAt: String? = nil,
            executeAfter: String? = nil,
            executeUntil: String? = nil,
            randomizeExecution: Bool? = nil,
            updatedAt: String? = nil,
            lastExecutedAt: String? = nil,
            lastFailureReason: String? = nil,
            executionEventId: Int64? = nil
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

extension Bluesky.ToolsOzoneModerationDefsScheduledActionView {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case pending
        case executed
        case cancelled
        case failed
        case other(String)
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
        public var rawValue: String {
            switch self {
            case .pending: "pending"
            case .executed: "executed"
            case .cancelled: "cancelled"
            case .failed: "failed"
            case .other(let value): value
            }
        }
    }
}
