public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsCancelScheduledTakedownEvent: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsCancelScheduledTakedownEvent.TypeValue
        public var comment: String?

        public init(comment: String? = nil) {
            self.comment = comment
            self.type = .toolsOzoneModerationDefsCancelScheduledTakedownEvent
        }

        private init(type: Bluesky.ToolsOzoneModerationDefsCancelScheduledTakedownEvent.TypeValue, comment: String?) {
            self.type = type
            self.comment = comment
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsCancelScheduledTakedownEvent.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsCancelScheduledTakedownEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsCancelScheduledTakedownEvent = "tools.ozone.moderation.defs#cancelScheduledTakedownEvent"
    }
}
