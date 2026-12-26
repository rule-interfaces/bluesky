public import Bluesky
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsOzoneModerationDefsModEventUnmute: Hashable, Sendable, JSON.Coded {
        @Named("$type")
        public let type: Bluesky.ToolsOzoneModerationDefsModEventUnmute.TypeValue
        public var comment: String?

        public init(comment: String? = nil) {
            self.comment = comment
            self.type = .toolsOzoneModerationDefsModEventUnmute
        }

        private init(type: Bluesky.ToolsOzoneModerationDefsModEventUnmute.TypeValue, comment: String?) {
            self.type = type
            self.comment = comment
        }
    }
}

extension Bluesky.ToolsOzoneModerationDefsModEventUnmute.TypeValue {
    public var description: String { rawValue }
}

extension Bluesky.ToolsOzoneModerationDefsModEventUnmute {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolsOzoneModerationDefsModEventUnmute = "tools.ozone.moderation.defs#modEventUnmute"
    }
}
