public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventMuteReporter: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsModEventMuteReporter.TypeValue
        public var comment: String?
        @Named("durationInHours")
        public var durationInHours: Int64?

        public init(comment: String? = nil, durationInHours: Int64? = nil) {
            self.comment = comment
            self.durationInHours = durationInHours
            self.type = .toolsOzoneModerationDefsModEventMuteReporter
        }

        private init(type: Bluesky.ToolsOzoneModerationDefsModEventMuteReporter.TypeValue, comment: String?, durationInHours: Int64?) {
            self.type = type
            self.comment = comment
            self.durationInHours = durationInHours
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsModEventMuteReporter.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsModEventMuteReporter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsModEventMuteReporter = "tools.ozone.moderation.defs#modEventMuteReporter"
    }
}
