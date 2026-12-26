public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsAgeAssurancePurgeEvent: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsAgeAssurancePurgeEvent.TypeValue
        public var comment: String

        public init(comment: String) {
            self.comment = comment
            self.type = .toolsOzoneModerationDefsAgeAssurancePurgeEvent
        }

        private init(type: Bluesky.ToolsOzoneModerationDefsAgeAssurancePurgeEvent.TypeValue, comment: String) {
            self.type = type
            self.comment = comment
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsAgeAssurancePurgeEvent.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsAgeAssurancePurgeEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsAgeAssurancePurgeEvent = "tools.ozone.moderation.defs#ageAssurancePurgeEvent"
    }
}
