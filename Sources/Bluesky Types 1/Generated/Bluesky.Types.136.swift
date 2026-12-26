public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsRevokeAccountCredentialsEvent: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsRevokeAccountCredentialsEvent.TypeValue
        public var comment: String

        public init(comment: String) {
            self.comment = comment
            self.type = .toolsOzoneModerationDefsRevokeAccountCredentialsEvent
        }

        private init(type: Bluesky.ToolsOzoneModerationDefsRevokeAccountCredentialsEvent.TypeValue, comment: String) {
            self.type = type
            self.comment = comment
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsRevokeAccountCredentialsEvent.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsRevokeAccountCredentialsEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsRevokeAccountCredentialsEvent = "tools.ozone.moderation.defs#revokeAccountCredentialsEvent"
    }
}
