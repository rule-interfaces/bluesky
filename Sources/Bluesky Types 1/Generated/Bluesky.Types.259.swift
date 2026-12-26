public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationGetAccountTimelineTimelineItemSummary: Hashable, Sendable, JSON.Coded {
        @Named("eventSubjectType")
        public var eventSubjectType: Bluesky.ToolsOzoneModerationGetAccountTimelineTimelineItemSummary.EventSubjectType
        @Named("eventType")
        public var eventType: Bluesky.ToolsOzoneModerationGetAccountTimelineTimelineItemSummary.EventType
        public var count: Int64

        public init(
            eventSubjectType: Bluesky.ToolsOzoneModerationGetAccountTimelineTimelineItemSummary.EventSubjectType,
            eventType: Bluesky.ToolsOzoneModerationGetAccountTimelineTimelineItemSummary.EventType,
            count: Int64
        ) {
            self.eventSubjectType = eventSubjectType
            self.eventType = eventType
            self.count = count
        }
    }
}

extension Bluesky.ToolsOzoneModerationGetAccountTimelineTimelineItemSummary.EventSubjectType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "record": .record
            case "chat": .chat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .record: "record"
        case .chat: "chat"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneModerationGetAccountTimelineTimelineItemSummary.EventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tools.ozone.moderation.defs#modEventTakedown": .toolsOzoneModerationDefsModEventTakedown
            case "tools.ozone.moderation.defs#modEventReverseTakedown": .toolsOzoneModerationDefsModEventReverseTakedown
            case "tools.ozone.moderation.defs#modEventComment": .toolsOzoneModerationDefsModEventComment
            case "tools.ozone.moderation.defs#modEventReport": .toolsOzoneModerationDefsModEventReport
            case "tools.ozone.moderation.defs#modEventLabel": .toolsOzoneModerationDefsModEventLabel
            case "tools.ozone.moderation.defs#modEventAcknowledge": .toolsOzoneModerationDefsModEventAcknowledge
            case "tools.ozone.moderation.defs#modEventEscalate": .toolsOzoneModerationDefsModEventEscalate
            case "tools.ozone.moderation.defs#modEventMute": .toolsOzoneModerationDefsModEventMute
            case "tools.ozone.moderation.defs#modEventUnmute": .toolsOzoneModerationDefsModEventUnmute
            case "tools.ozone.moderation.defs#modEventMuteReporter": .toolsOzoneModerationDefsModEventMuteReporter
            case "tools.ozone.moderation.defs#modEventUnmuteReporter": .toolsOzoneModerationDefsModEventUnmuteReporter
            case "tools.ozone.moderation.defs#modEventEmail": .toolsOzoneModerationDefsModEventEmail
            case "tools.ozone.moderation.defs#modEventResolveAppeal": .toolsOzoneModerationDefsModEventResolveAppeal
            case "tools.ozone.moderation.defs#modEventDivert": .toolsOzoneModerationDefsModEventDivert
            case "tools.ozone.moderation.defs#modEventTag": .toolsOzoneModerationDefsModEventTag
            case "tools.ozone.moderation.defs#accountEvent": .toolsOzoneModerationDefsAccountEvent
            case "tools.ozone.moderation.defs#identityEvent": .toolsOzoneModerationDefsIdentityEvent
            case "tools.ozone.moderation.defs#recordEvent": .toolsOzoneModerationDefsRecordEvent
            case "tools.ozone.moderation.defs#modEventPriorityScore": .toolsOzoneModerationDefsModEventPriorityScore
            case "tools.ozone.moderation.defs#revokeAccountCredentialsEvent": .toolsOzoneModerationDefsRevokeAccountCredentialsEvent
            case "tools.ozone.moderation.defs#ageAssuranceEvent": .toolsOzoneModerationDefsAgeAssuranceEvent
            case "tools.ozone.moderation.defs#ageAssuranceOverrideEvent": .toolsOzoneModerationDefsAgeAssuranceOverrideEvent
            case "tools.ozone.moderation.defs#timelineEventPlcCreate": .toolsOzoneModerationDefsTimelineEventPlcCreate
            case "tools.ozone.moderation.defs#timelineEventPlcOperation": .toolsOzoneModerationDefsTimelineEventPlcOperation
            case "tools.ozone.moderation.defs#timelineEventPlcTombstone": .toolsOzoneModerationDefsTimelineEventPlcTombstone
            case "tools.ozone.hosting.getAccountHistory#accountCreated": .toolsOzoneHostingGetAccountHistoryAccountCreated
            case "tools.ozone.hosting.getAccountHistory#emailConfirmed": .toolsOzoneHostingGetAccountHistoryEmailConfirmed
            case "tools.ozone.hosting.getAccountHistory#passwordUpdated": .toolsOzoneHostingGetAccountHistoryPasswordUpdated
            case "tools.ozone.hosting.getAccountHistory#handleUpdated": .toolsOzoneHostingGetAccountHistoryHandleUpdated
            case "tools.ozone.moderation.defs#scheduleTakedownEvent": .toolsOzoneModerationDefsScheduleTakedownEvent
            case "tools.ozone.moderation.defs#cancelScheduledTakedownEvent": .toolsOzoneModerationDefsCancelScheduledTakedownEvent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .toolsOzoneModerationDefsModEventTakedown: "tools.ozone.moderation.defs#modEventTakedown"
        case .toolsOzoneModerationDefsModEventReverseTakedown: "tools.ozone.moderation.defs#modEventReverseTakedown"
        case .toolsOzoneModerationDefsModEventComment: "tools.ozone.moderation.defs#modEventComment"
        case .toolsOzoneModerationDefsModEventReport: "tools.ozone.moderation.defs#modEventReport"
        case .toolsOzoneModerationDefsModEventLabel: "tools.ozone.moderation.defs#modEventLabel"
        case .toolsOzoneModerationDefsModEventAcknowledge: "tools.ozone.moderation.defs#modEventAcknowledge"
        case .toolsOzoneModerationDefsModEventEscalate: "tools.ozone.moderation.defs#modEventEscalate"
        case .toolsOzoneModerationDefsModEventMute: "tools.ozone.moderation.defs#modEventMute"
        case .toolsOzoneModerationDefsModEventUnmute: "tools.ozone.moderation.defs#modEventUnmute"
        case .toolsOzoneModerationDefsModEventMuteReporter: "tools.ozone.moderation.defs#modEventMuteReporter"
        case .toolsOzoneModerationDefsModEventUnmuteReporter: "tools.ozone.moderation.defs#modEventUnmuteReporter"
        case .toolsOzoneModerationDefsModEventEmail: "tools.ozone.moderation.defs#modEventEmail"
        case .toolsOzoneModerationDefsModEventResolveAppeal: "tools.ozone.moderation.defs#modEventResolveAppeal"
        case .toolsOzoneModerationDefsModEventDivert: "tools.ozone.moderation.defs#modEventDivert"
        case .toolsOzoneModerationDefsModEventTag: "tools.ozone.moderation.defs#modEventTag"
        case .toolsOzoneModerationDefsAccountEvent: "tools.ozone.moderation.defs#accountEvent"
        case .toolsOzoneModerationDefsIdentityEvent: "tools.ozone.moderation.defs#identityEvent"
        case .toolsOzoneModerationDefsRecordEvent: "tools.ozone.moderation.defs#recordEvent"
        case .toolsOzoneModerationDefsModEventPriorityScore: "tools.ozone.moderation.defs#modEventPriorityScore"
        case .toolsOzoneModerationDefsRevokeAccountCredentialsEvent: "tools.ozone.moderation.defs#revokeAccountCredentialsEvent"
        case .toolsOzoneModerationDefsAgeAssuranceEvent: "tools.ozone.moderation.defs#ageAssuranceEvent"
        case .toolsOzoneModerationDefsAgeAssuranceOverrideEvent: "tools.ozone.moderation.defs#ageAssuranceOverrideEvent"
        case .toolsOzoneModerationDefsTimelineEventPlcCreate: "tools.ozone.moderation.defs#timelineEventPlcCreate"
        case .toolsOzoneModerationDefsTimelineEventPlcOperation: "tools.ozone.moderation.defs#timelineEventPlcOperation"
        case .toolsOzoneModerationDefsTimelineEventPlcTombstone: "tools.ozone.moderation.defs#timelineEventPlcTombstone"
        case .toolsOzoneHostingGetAccountHistoryAccountCreated: "tools.ozone.hosting.getAccountHistory#accountCreated"
        case .toolsOzoneHostingGetAccountHistoryEmailConfirmed: "tools.ozone.hosting.getAccountHistory#emailConfirmed"
        case .toolsOzoneHostingGetAccountHistoryPasswordUpdated: "tools.ozone.hosting.getAccountHistory#passwordUpdated"
        case .toolsOzoneHostingGetAccountHistoryHandleUpdated: "tools.ozone.hosting.getAccountHistory#handleUpdated"
        case .toolsOzoneModerationDefsScheduleTakedownEvent: "tools.ozone.moderation.defs#scheduleTakedownEvent"
        case .toolsOzoneModerationDefsCancelScheduledTakedownEvent: "tools.ozone.moderation.defs#cancelScheduledTakedownEvent"
        case .other(let value): value
        }
    }
}

extension Bluesky.ToolsOzoneModerationGetAccountTimelineTimelineItemSummary {
    public enum EventSubjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case record
        case chat
        case other(String)
    }
}

extension Bluesky.ToolsOzoneModerationGetAccountTimelineTimelineItemSummary {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case toolsOzoneModerationDefsModEventTakedown
        case toolsOzoneModerationDefsModEventReverseTakedown
        case toolsOzoneModerationDefsModEventComment
        case toolsOzoneModerationDefsModEventReport
        case toolsOzoneModerationDefsModEventLabel
        case toolsOzoneModerationDefsModEventAcknowledge
        case toolsOzoneModerationDefsModEventEscalate
        case toolsOzoneModerationDefsModEventMute
        case toolsOzoneModerationDefsModEventUnmute
        case toolsOzoneModerationDefsModEventMuteReporter
        case toolsOzoneModerationDefsModEventUnmuteReporter
        case toolsOzoneModerationDefsModEventEmail
        case toolsOzoneModerationDefsModEventResolveAppeal
        case toolsOzoneModerationDefsModEventDivert
        case toolsOzoneModerationDefsModEventTag
        case toolsOzoneModerationDefsAccountEvent
        case toolsOzoneModerationDefsIdentityEvent
        case toolsOzoneModerationDefsRecordEvent
        case toolsOzoneModerationDefsModEventPriorityScore
        case toolsOzoneModerationDefsRevokeAccountCredentialsEvent
        case toolsOzoneModerationDefsAgeAssuranceEvent
        case toolsOzoneModerationDefsAgeAssuranceOverrideEvent
        case toolsOzoneModerationDefsTimelineEventPlcCreate
        case toolsOzoneModerationDefsTimelineEventPlcOperation
        case toolsOzoneModerationDefsTimelineEventPlcTombstone
        case toolsOzoneHostingGetAccountHistoryAccountCreated
        case toolsOzoneHostingGetAccountHistoryEmailConfirmed
        case toolsOzoneHostingGetAccountHistoryPasswordUpdated
        case toolsOzoneHostingGetAccountHistoryHandleUpdated
        case toolsOzoneModerationDefsScheduleTakedownEvent
        case toolsOzoneModerationDefsCancelScheduledTakedownEvent
        case other(String)
    }
}
