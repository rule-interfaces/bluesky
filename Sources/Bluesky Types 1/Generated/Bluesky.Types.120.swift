public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventMute: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsModEventMute.TypeValue
        @Named("durationInHours")
        public var durationInHours: Int64
        public var comment: String?

        public init(durationInHours: Int64, comment: String? = nil) {
            self.durationInHours = durationInHours
            self.comment = comment
            self.type = .toolsOzoneModerationDefsModEventMute
        }

        private init(type: Bluesky.ToolsOzoneModerationDefsModEventMute.TypeValue, durationInHours: Int64, comment: String?) {
            self.type = type
            self.durationInHours = durationInHours
            self.comment = comment
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsModEventMute.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsModEventMute {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsModEventMute = "tools.ozone.moderation.defs#modEventMute"
    }
}
