public import Bluesky
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsScheduleTakedownEvent: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsScheduleTakedownEvent.TypeValue
        public var comment: String?
        @Named("executeAt")
        public var executeAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("executeAfter")
        public var executeAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("executeUntil")
        public var executeUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            comment: String? = nil,
            executeAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            executeAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            executeUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.comment = comment
            self.executeAt = executeAt
            self.executeAfter = executeAfter
            self.executeUntil = executeUntil
            self.type = .toolsOzoneModerationDefsScheduleTakedownEvent
        }

        private init(
            type: Bluesky.ToolsOzoneModerationDefsScheduleTakedownEvent.TypeValue,
            comment: String?,
            executeAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            executeAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            executeUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.comment = comment
            self.executeAt = executeAt
            self.executeAfter = executeAfter
            self.executeUntil = executeUntil
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsScheduleTakedownEvent.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsScheduleTakedownEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsScheduleTakedownEvent = "tools.ozone.moderation.defs#scheduleTakedownEvent"
    }
}
