import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventView: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var event: Bluesky.ToolsOzoneModerationDefsModEventView.Event
        public var subject: Bluesky.ToolsOzoneModerationDefsModEventView.Subject
        @Named("subjectBlobCids")
        public var subjectBlobCids: [String]
        @Named("createdBy")
        public var createdBy: String
        @Named("createdAt")
        public var createdAt: String
        @Named("creatorHandle")
        public var creatorHandle: String?
        @Named("subjectHandle")
        public var subjectHandle: String?
        @Named("modTool")
        public var modTool: Bluesky.ToolsOzoneModerationDefsModTool?

        public init(
            id: Int64,
            event: Bluesky.ToolsOzoneModerationDefsModEventView.Event,
            subject: Bluesky.ToolsOzoneModerationDefsModEventView.Subject,
            subjectBlobCids: [String],
            createdBy: String,
            createdAt: String,
            creatorHandle: String? = nil,
            subjectHandle: String? = nil,
            modTool: Bluesky.ToolsOzoneModerationDefsModTool? = nil
        ) {
            self.id = id
            self.event = event
            self.subject = subject
            self.subjectBlobCids = subjectBlobCids
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.creatorHandle = creatorHandle
            self.subjectHandle = subjectHandle
            self.modTool = modTool
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsModEventView {
    public enum Event: Hashable, Sendable, JSON.Coded {
        indirect case toolsOzoneModerationDefsModEventTakedown(Bluesky.ToolsOzoneModerationDefsModEventTakedown)
        indirect case toolsOzoneModerationDefsModEventReverseTakedown(Bluesky.ToolsOzoneModerationDefsModEventReverseTakedown)
        indirect case toolsOzoneModerationDefsModEventComment(Bluesky.ToolsOzoneModerationDefsModEventComment)
        indirect case toolsOzoneModerationDefsModEventReport(Bluesky.ToolsOzoneModerationDefsModEventReport)
        indirect case toolsOzoneModerationDefsModEventLabel(Bluesky.ToolsOzoneModerationDefsModEventLabel)
        indirect case toolsOzoneModerationDefsModEventAcknowledge(Bluesky.ToolsOzoneModerationDefsModEventAcknowledge)
        indirect case toolsOzoneModerationDefsModEventEscalate(Bluesky.ToolsOzoneModerationDefsModEventEscalate)
        indirect case toolsOzoneModerationDefsModEventMute(Bluesky.ToolsOzoneModerationDefsModEventMute)
        indirect case toolsOzoneModerationDefsModEventUnmute(Bluesky.ToolsOzoneModerationDefsModEventUnmute)
        indirect case toolsOzoneModerationDefsModEventMuteReporter(Bluesky.ToolsOzoneModerationDefsModEventMuteReporter)
        indirect case toolsOzoneModerationDefsModEventUnmuteReporter(Bluesky.ToolsOzoneModerationDefsModEventUnmuteReporter)
        indirect case toolsOzoneModerationDefsModEventEmail(Bluesky.ToolsOzoneModerationDefsModEventEmail)
        indirect case toolsOzoneModerationDefsModEventResolveAppeal(Bluesky.ToolsOzoneModerationDefsModEventResolveAppeal)
        indirect case toolsOzoneModerationDefsModEventDivert(Bluesky.ToolsOzoneModerationDefsModEventDivert)
        indirect case toolsOzoneModerationDefsModEventTag(Bluesky.ToolsOzoneModerationDefsModEventTag)
        indirect case toolsOzoneModerationDefsAccountEvent(Bluesky.ToolsOzoneModerationDefsAccountEvent)
        indirect case toolsOzoneModerationDefsIdentityEvent(Bluesky.ToolsOzoneModerationDefsIdentityEvent)
        indirect case toolsOzoneModerationDefsRecordEvent(Bluesky.ToolsOzoneModerationDefsRecordEvent)
        indirect case toolsOzoneModerationDefsModEventPriorityScore(Bluesky.ToolsOzoneModerationDefsModEventPriorityScore)
        indirect case toolsOzoneModerationDefsAgeAssuranceEvent(Bluesky.ToolsOzoneModerationDefsAgeAssuranceEvent)
        indirect case toolsOzoneModerationDefsAgeAssuranceOverrideEvent(Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent)
        indirect case toolsOzoneModerationDefsAgeAssurancePurgeEvent(Bluesky.ToolsOzoneModerationDefsAgeAssurancePurgeEvent)
        indirect case toolsOzoneModerationDefsRevokeAccountCredentialsEvent(Bluesky.ToolsOzoneModerationDefsRevokeAccountCredentialsEvent)
        indirect case toolsOzoneModerationDefsScheduleTakedownEvent(Bluesky.ToolsOzoneModerationDefsScheduleTakedownEvent)
        indirect case toolsOzoneModerationDefsCancelScheduledTakedownEvent(Bluesky.ToolsOzoneModerationDefsCancelScheduledTakedownEvent)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#ageAssuranceEvent") {
                        return .toolsOzoneModerationDefsAgeAssuranceEvent(try Bluesky.ToolsOzoneModerationDefsAgeAssuranceEvent.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventLabel") {
                        return .toolsOzoneModerationDefsModEventLabel(try Bluesky.ToolsOzoneModerationDefsModEventLabel.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventTag") {
                        return .toolsOzoneModerationDefsModEventTag(try Bluesky.ToolsOzoneModerationDefsModEventTag.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#accountEvent") {
                        return .toolsOzoneModerationDefsAccountEvent(try Bluesky.ToolsOzoneModerationDefsAccountEvent.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#recordEvent") {
                        return .toolsOzoneModerationDefsRecordEvent(try Bluesky.ToolsOzoneModerationDefsRecordEvent.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#ageAssuranceOverrideEvent") {
                        return .toolsOzoneModerationDefsAgeAssuranceOverrideEvent(try Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventReport") {
                        return .toolsOzoneModerationDefsModEventReport(try Bluesky.ToolsOzoneModerationDefsModEventReport.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventMute") {
                        return .toolsOzoneModerationDefsModEventMute(try Bluesky.ToolsOzoneModerationDefsModEventMute.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventEmail") {
                        return .toolsOzoneModerationDefsModEventEmail(try Bluesky.ToolsOzoneModerationDefsModEventEmail.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#identityEvent") {
                        return .toolsOzoneModerationDefsIdentityEvent(try Bluesky.ToolsOzoneModerationDefsIdentityEvent.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventPriorityScore") {
                        return .toolsOzoneModerationDefsModEventPriorityScore(try Bluesky.ToolsOzoneModerationDefsModEventPriorityScore.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#ageAssurancePurgeEvent") {
                        return .toolsOzoneModerationDefsAgeAssurancePurgeEvent(try Bluesky.ToolsOzoneModerationDefsAgeAssurancePurgeEvent.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#revokeAccountCredentialsEvent") {
                        return .toolsOzoneModerationDefsRevokeAccountCredentialsEvent(try Bluesky.ToolsOzoneModerationDefsRevokeAccountCredentialsEvent.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventTakedown") {
                        return .toolsOzoneModerationDefsModEventTakedown(try Bluesky.ToolsOzoneModerationDefsModEventTakedown.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventReverseTakedown") {
                        return .toolsOzoneModerationDefsModEventReverseTakedown(try Bluesky.ToolsOzoneModerationDefsModEventReverseTakedown.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventComment") {
                        return .toolsOzoneModerationDefsModEventComment(try Bluesky.ToolsOzoneModerationDefsModEventComment.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventAcknowledge") {
                        return .toolsOzoneModerationDefsModEventAcknowledge(try Bluesky.ToolsOzoneModerationDefsModEventAcknowledge.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventEscalate") {
                        return .toolsOzoneModerationDefsModEventEscalate(try Bluesky.ToolsOzoneModerationDefsModEventEscalate.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventUnmute") {
                        return .toolsOzoneModerationDefsModEventUnmute(try Bluesky.ToolsOzoneModerationDefsModEventUnmute.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventMuteReporter") {
                        return .toolsOzoneModerationDefsModEventMuteReporter(try Bluesky.ToolsOzoneModerationDefsModEventMuteReporter.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventUnmuteReporter") {
                        return .toolsOzoneModerationDefsModEventUnmuteReporter(try Bluesky.ToolsOzoneModerationDefsModEventUnmuteReporter.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventResolveAppeal") {
                        return .toolsOzoneModerationDefsModEventResolveAppeal(try Bluesky.ToolsOzoneModerationDefsModEventResolveAppeal.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#modEventDivert") {
                        return .toolsOzoneModerationDefsModEventDivert(try Bluesky.ToolsOzoneModerationDefsModEventDivert.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#scheduleTakedownEvent") {
                        return .toolsOzoneModerationDefsScheduleTakedownEvent(try Bluesky.ToolsOzoneModerationDefsScheduleTakedownEvent.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("tools.ozone.moderation.defs#cancelScheduledTakedownEvent") {
                        return .toolsOzoneModerationDefsCancelScheduledTakedownEvent(try Bluesky.ToolsOzoneModerationDefsCancelScheduledTakedownEvent.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .toolsOzoneModerationDefsModEventTakedown(let value): try Bluesky.ToolsOzoneModerationDefsModEventTakedown.coder.json(value)
                    case .toolsOzoneModerationDefsModEventReverseTakedown(let value): try Bluesky.ToolsOzoneModerationDefsModEventReverseTakedown.coder.json(value)
                    case .toolsOzoneModerationDefsModEventComment(let value): try Bluesky.ToolsOzoneModerationDefsModEventComment.coder.json(value)
                    case .toolsOzoneModerationDefsModEventReport(let value): try Bluesky.ToolsOzoneModerationDefsModEventReport.coder.json(value)
                    case .toolsOzoneModerationDefsModEventLabel(let value): try Bluesky.ToolsOzoneModerationDefsModEventLabel.coder.json(value)
                    case .toolsOzoneModerationDefsModEventAcknowledge(let value): try Bluesky.ToolsOzoneModerationDefsModEventAcknowledge.coder.json(value)
                    case .toolsOzoneModerationDefsModEventEscalate(let value): try Bluesky.ToolsOzoneModerationDefsModEventEscalate.coder.json(value)
                    case .toolsOzoneModerationDefsModEventMute(let value): try Bluesky.ToolsOzoneModerationDefsModEventMute.coder.json(value)
                    case .toolsOzoneModerationDefsModEventUnmute(let value): try Bluesky.ToolsOzoneModerationDefsModEventUnmute.coder.json(value)
                    case .toolsOzoneModerationDefsModEventMuteReporter(let value): try Bluesky.ToolsOzoneModerationDefsModEventMuteReporter.coder.json(value)
                    case .toolsOzoneModerationDefsModEventUnmuteReporter(let value): try Bluesky.ToolsOzoneModerationDefsModEventUnmuteReporter.coder.json(value)
                    case .toolsOzoneModerationDefsModEventEmail(let value): try Bluesky.ToolsOzoneModerationDefsModEventEmail.coder.json(value)
                    case .toolsOzoneModerationDefsModEventResolveAppeal(let value): try Bluesky.ToolsOzoneModerationDefsModEventResolveAppeal.coder.json(value)
                    case .toolsOzoneModerationDefsModEventDivert(let value): try Bluesky.ToolsOzoneModerationDefsModEventDivert.coder.json(value)
                    case .toolsOzoneModerationDefsModEventTag(let value): try Bluesky.ToolsOzoneModerationDefsModEventTag.coder.json(value)
                    case .toolsOzoneModerationDefsAccountEvent(let value): try Bluesky.ToolsOzoneModerationDefsAccountEvent.coder.json(value)
                    case .toolsOzoneModerationDefsIdentityEvent(let value): try Bluesky.ToolsOzoneModerationDefsIdentityEvent.coder.json(value)
                    case .toolsOzoneModerationDefsRecordEvent(let value): try Bluesky.ToolsOzoneModerationDefsRecordEvent.coder.json(value)
                    case .toolsOzoneModerationDefsModEventPriorityScore(let value): try Bluesky.ToolsOzoneModerationDefsModEventPriorityScore.coder.json(value)
                    case .toolsOzoneModerationDefsAgeAssuranceEvent(let value): try Bluesky.ToolsOzoneModerationDefsAgeAssuranceEvent.coder.json(value)
                    case .toolsOzoneModerationDefsAgeAssuranceOverrideEvent(let value): try Bluesky.ToolsOzoneModerationDefsAgeAssuranceOverrideEvent.coder.json(value)
                    case .toolsOzoneModerationDefsAgeAssurancePurgeEvent(let value): try Bluesky.ToolsOzoneModerationDefsAgeAssurancePurgeEvent.coder.json(value)
                    case .toolsOzoneModerationDefsRevokeAccountCredentialsEvent(let value): try Bluesky.ToolsOzoneModerationDefsRevokeAccountCredentialsEvent.coder.json(value)
                    case .toolsOzoneModerationDefsScheduleTakedownEvent(let value): try Bluesky.ToolsOzoneModerationDefsScheduleTakedownEvent.coder.json(value)
                    case .toolsOzoneModerationDefsCancelScheduledTakedownEvent(let value): try Bluesky.ToolsOzoneModerationDefsCancelScheduledTakedownEvent.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsModEventView {
    public enum Subject: Hashable, Sendable, JSON.Coded {
        indirect case comAtprotoAdminDefsRepoRef(Bluesky.ComAtprotoAdminDefsRepoRef)
        indirect case comAtprotoRepoStrongRefMember(Bluesky.ComAtprotoRepoStrongRefMember)
        indirect case chatBskyConvoDefsMessageRef(Bluesky.ChatBskyConvoDefsMessageRef)
        indirect case chatBskyConvoDefsConvoRef(Bluesky.ChatBskyConvoDefsConvoRef)
        case other(JSON)
        public static var coder: Bluesky.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#messageRef") {
                        return .chatBskyConvoDefsMessageRef(try Bluesky.ChatBskyConvoDefsMessageRef.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("com.atproto.repo.strongRef") {
                        return .comAtprotoRepoStrongRefMember(try Bluesky.ComAtprotoRepoStrongRefMember.coder.parse(json: json))
                    }
                    if json.isObject && json["$type"] == .string("chat.bsky.convo.defs#convoRef") { return .chatBskyConvoDefsConvoRef(try Bluesky.ChatBskyConvoDefsConvoRef.coder.parse(json: json)) }
                    if json.isObject && json["$type"] == .string("com.atproto.admin.defs#repoRef") {
                        return .comAtprotoAdminDefsRepoRef(try Bluesky.ComAtprotoAdminDefsRepoRef.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .comAtprotoAdminDefsRepoRef(let value): try Bluesky.ComAtprotoAdminDefsRepoRef.coder.json(value)
                    case .comAtprotoRepoStrongRefMember(let value): try Bluesky.ComAtprotoRepoStrongRefMember.coder.json(value)
                    case .chatBskyConvoDefsMessageRef(let value): try Bluesky.ChatBskyConvoDefsMessageRef.coder.json(value)
                    case .chatBskyConvoDefsConvoRef(let value): try Bluesky.ChatBskyConvoDefsConvoRef.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
